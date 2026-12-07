import csv, hashlib, io, os, secrets
from contextlib import asynccontextmanager
from pathlib import Path
from typing import Optional
from fastapi import BackgroundTasks, Depends, FastAPI, Header, HTTPException
from fastapi.responses import Response
from fastapi.staticfiles import StaticFiles
from psycopg.types.json import Jsonb
from pydantic import BaseModel, Field
from . import db
from .runner import ACTIONS, run_scenario

def hash_pwd(p): return hashlib.sha256(f"qa_panel_secret_salt:{p}".encode()).hexdigest()

def seed():
    with db.get_conn() as conn:
        role = conn.execute("SELECT id FROM roles WHERE name='admin'").fetchone()
        if role and not conn.execute("SELECT id FROM users WHERE username='admin'").fetchone():
            conn.execute("INSERT INTO users (username, password_hash, role_id, is_superadmin) VALUES ('admin',%s,%s,TRUE)", (hash_pwd("admin123"), role["id"]))
        if not conn.execute("SELECT id FROM sites LIMIT 1").fetchone():
            conn.execute("INSERT INTO sites (name, base_url) VALUES ('Тестовый стенд','https://shop.3-test.mts.by')")

@asynccontextmanager
async def lifespan(_: FastAPI):
    db.init_db()
    seed()
    yield

app = FastAPI(lifespan=lifespan)

def get_user(x_token: Optional[str] = Header(None)):
    if not x_token: raise HTTPException(401)
    with db.get_conn() as conn:
        u = conn.execute("SELECT u.id, u.username, r.name AS role, u.is_superadmin FROM user_sessions s JOIN users u ON u.id=s.user_id JOIN roles r ON r.id=u.role_id WHERE s.token=%s", (x_token,)).fetchone()
    if not u: raise HTTPException(401)
    return u

def admin_only(u=Depends(get_user)):
    if u["role"] != "admin" and not u["is_superadmin"]: raise HTTPException(403)
    return u

class LoginBody(BaseModel): username: str; password: str
class UserBody(BaseModel): username: str; password: str; role_id: int
class SiteBody(BaseModel): name: str; base_url: str; sitemap_url: str = ""; timeout_sec: int = 10; default_on_error: str = "stop"
class StepBody(BaseModel): action: str; target: str = ""; value: str = ""; on_error: str = ""
class ScenarioBody(BaseModel): site_id: int; name: str; description: str = ""; on_error: str = "stop"; steps: list[StepBody]

@app.post("/api/auth/login")
def login(d: LoginBody):
    with db.get_conn() as conn:
        u = conn.execute("SELECT u.*, r.name AS role FROM users u JOIN roles r ON r.id=u.role_id WHERE u.username=%s", (d.username,)).fetchone()
        if not u or u["password_hash"] != hash_pwd(d.password): raise HTTPException(401, "Неверный логин или пароль")
        t = secrets.token_hex(32)
        conn.execute("INSERT INTO user_sessions (token, user_id) VALUES (%s,%s)", (t, u["id"]))
    return {"token": t, "user": {"username": u["username"], "role": u["role"], "is_superadmin": u["is_superadmin"]}}

@app.get("/api/auth/me")
def me(u=Depends(get_user)): return u

@app.get("/api/dashboard")
def dash(user=Depends(get_user)):
    if user["role"] != "admin" and not user["is_superadmin"]:
        return {"sites": [], "users_count": 0, "roles_count": 0, "total_defects": 0}
    
    with db.get_conn() as conn:
        sites = conn.execute("SELECT st.*, COUNT(sc.id) AS scenarios_count FROM sites st LEFT JOIN scenarios sc ON sc.site_id=st.id GROUP BY st.id").fetchall()
        return {
            "sites": sites, 
            "users_count": conn.execute("SELECT COUNT(*) AS c FROM users").fetchone()["c"], 
            "roles_count": conn.execute("SELECT COUNT(*) AS c FROM roles").fetchone()["c"], 
            "total_defects": conn.execute("SELECT COALESCE(SUM(defects_count),0) AS d FROM runs").fetchone()["d"]
        } 

@app.get("/api/users")
def list_users(_=Depends(admin_only)):
    with db.get_conn() as conn: return conn.execute("SELECT u.id, u.username, u.role_id, r.name AS role_name, u.is_superadmin FROM users u JOIN roles r ON r.id=u.role_id").fetchall()

@app.post("/api/users", status_code=201)
def add_user(d: UserBody, _=Depends(admin_only)):
    with db.get_conn() as conn:
        try:
            return conn.execute("INSERT INTO users (username, password_hash, role_id) VALUES (%s,%s,%s) RETURNING id, username, role_id, is_superadmin", (d.username, hash_pwd(d.password), d.role_id)).fetchone()
        except Exception: raise HTTPException(400, "Логин занят")

@app.get("/api/sites")
def list_sites(_=Depends(get_user)):
    with db.get_conn() as conn: return conn.execute("SELECT * FROM sites ORDER BY id").fetchall()

@app.post("/api/sites", status_code=201)
def add_site(d: SiteBody, _=Depends(admin_only)):
    with db.get_conn() as conn:
        return conn.execute("INSERT INTO sites (name, base_url, sitemap_url, timeout_sec, default_on_error) VALUES (%s,%s,%s,%s,%s) RETURNING *", (d.name, d.base_url, d.sitemap_url, d.timeout_sec, d.default_on_error)).fetchone()

@app.get("/api/actions")
def get_actions(_=Depends(get_user)): return ACTIONS

@app.get("/api/scenarios")
def list_scenarios(_=Depends(get_user)):
    with db.get_conn() as conn: return conn.execute("SELECT sc.*, st.name AS site_name FROM scenarios sc JOIN sites st ON st.id=sc.site_id ORDER BY sc.id").fetchall()

@app.post("/api/scenarios", status_code=201)
def add_scenario(d: ScenarioBody, _=Depends(get_user)):
    with db.get_conn() as conn:
        return conn.execute("INSERT INTO scenarios (site_id, name, description, on_error, steps) VALUES (%s,%s,%s,%s,%s) RETURNING *", (d.site_id, d.name, d.description, d.on_error, Jsonb([s.model_dump() for s in d.steps]))).fetchone()

@app.post("/api/scenarios/{sc_id}/run", status_code=202)
def run_sc(sc_id: int, bg: BackgroundTasks, _=Depends(get_user)):
    with db.get_conn() as conn:
        sc = conn.execute("SELECT * FROM scenarios WHERE id=%s", (sc_id,)).fetchone()
        if not sc: raise HTTPException(404, "Сценарий не найден")
        st = conn.execute("SELECT * FROM sites WHERE id=%s", (sc["site_id"],)).fetchone()
        r = conn.execute("INSERT INTO runs (site_id, scenario_id, scenario_name) VALUES (%s,%s,%s) RETURNING id", (st["id"], sc_id, sc["name"])).fetchone()
    bg.add_task(run_scenario, r["id"], sc, st)
    return {"run_id": r["id"]}

@app.get("/api/runs")
def list_runs(_=Depends(get_user)):
    with db.get_conn() as conn: return conn.execute("SELECT r.*, st.name AS site_name FROM runs r LEFT JOIN sites st ON st.id=r.site_id ORDER BY r.id DESC LIMIT 100").fetchall()

@app.get("/api/runs/{r_id}")
def get_run(r_id: int, _=Depends(get_user)):
    with db.get_conn() as conn:
        run = conn.execute("SELECT * FROM runs WHERE id=%s", (r_id,)).fetchone()
        if not run: raise HTTPException(404)
        run["steps"] = conn.execute("SELECT * FROM run_steps WHERE run_id=%s ORDER BY position", (r_id,)).fetchall()
    return run

@app.get("/api/runs/{r_id}/export.csv")
def export_csv(r_id: int):
    with db.get_conn() as conn:
        run = conn.execute("SELECT * FROM runs WHERE id=%s", (r_id,)).fetchone()
        steps = conn.execute("SELECT * FROM run_steps WHERE run_id=%s ORDER BY position", (r_id,)).fetchall()
    buf = io.StringIO()
    w = csv.writer(buf, delimiter=";")
    w.writerow(["№","Действие","Селектор","Значение","Статус","Сообщение","мс"])
    for s in steps: w.writerow([s["position"], s["action"], s["target"], s["value"], s["status"], s["message"], s["duration_ms"]])
    return Response(content="\ufeff"+buf.getvalue(), media_type="text/csv; charset=utf-8", headers={"Content-Disposition": f'attachment; filename="run_{r_id}.csv"'})
@app.put("/api/sites/{site_id}")
def edit_site(site_id: int, d: SiteBody, _=Depends(admin_only)):
    with db.get_conn() as conn:
        row = conn.execute(
            "UPDATE sites SET name=%s, base_url=%s, sitemap_url=%s, timeout_sec=%s, default_on_error=%s WHERE id=%s RETURNING *", 
            (d.name, d.base_url, d.sitemap_url, d.timeout_sec, d.default_on_error, site_id)
        ).fetchone()
    if not row: raise HTTPException(404, "Сайт не найден")
    return row

@app.delete("/api/sites/{site_id}", status_code=204)
def del_site(site_id: int, _=Depends(admin_only)):
    with db.get_conn() as conn:
        conn.execute("DELETE FROM sites WHERE id=%s", (site_id,))

@app.put("/api/users/{user_id}")
def edit_user(user_id: int, d: UserBody, _=Depends(admin_only)):
    with db.get_conn() as conn:
        if d.password:
            row = conn.execute(
                "UPDATE users SET username=%s, password_hash=%s, role_id=%s WHERE id=%s RETURNING id, username, role_id, is_superadmin", 
                (d.username, hash_pwd(d.password), d.role_id, user_id)
            ).fetchone()
        else:
            row = conn.execute(
                "UPDATE users SET username=%s, role_id=%s WHERE id=%s RETURNING id, username, role_id, is_superadmin", 
                (d.username, d.role_id, user_id)
            ).fetchone()
    if not row: raise HTTPException(404, "Пользователь не найден")
    return row

@app.delete("/api/users/{user_id}", status_code=204)
def del_user(user_id: int, _=Depends(admin_only)):
    with db.get_conn() as conn:
        conn.execute("DELETE FROM users WHERE id=%s", (user_id,))

@app.put("/api/scenarios/{scenario_id}")
def edit_scenario(scenario_id: int, d: ScenarioBody, _=Depends(get_user)):
    with db.get_conn() as conn:
        row = conn.execute(
            "UPDATE scenarios SET site_id=%s, name=%s, description=%s, on_error=%s, steps=%s, updated_at=now() WHERE id=%s RETURNING *", 
            (d.site_id, d.name, d.description, d.on_error, Jsonb([s.model_dump() for s in d.steps]), scenario_id)
        ).fetchone()
    if not row: raise HTTPException(404, "Сценарий не найден")
    return row

@app.delete("/api/scenarios/{scenario_id}", status_code=204)
def del_scenario(scenario_id: int, _=Depends(get_user)):
    with db.get_conn() as conn:
        conn.execute("DELETE FROM scenarios WHERE id=%s", (scenario_id,))

@app.delete("/api/runs/{run_id}", status_code=204)
def del_run(run_id: int, _=Depends(get_user)):
    with db.get_conn() as conn:
        conn.execute("DELETE FROM runs WHERE id=%s", (run_id,))
app.mount("/", StaticFiles(directory=Path(__file__).parent.parent / "static", html=True))