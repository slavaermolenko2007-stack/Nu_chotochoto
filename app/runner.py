import os
import time
import urllib.parse
import xml.etree.ElementTree as ET
import requests
from selenium import webdriver
from selenium.common.exceptions import TimeoutException
from selenium.webdriver.common.by import By
from selenium.webdriver.common.keys import Keys
from selenium.webdriver.chrome.options import Options
from selenium.webdriver.support import expected_conditions as EC
from selenium.webdriver.support.ui import WebDriverWait
from . import db

TIMEOUT = int(os.getenv("STEP_TIMEOUT", "10"))
HEADLESS = os.getenv("HEADLESS", "1") == "1"

ACTIONS = {
    "open": {"label": "Открыть страницу", "target": None, "value": "URL или путь (/catalog)"},
    "click": {"label": "Кликнуть по элементу", "target": "CSS или XPath", "value": None},
    "type": {"label": "Ввести текст", "target": "CSS или XPath", "value": "Текст"},
    "type_masked": {"label": "Ввод с маской", "target": "CSS или XPath", "value": "Цифры"},
    "press_enter": {"label": "Нажать Enter", "target": "CSS или XPath", "value": None},
    "wait": {"label": "Пауза", "target": None, "value": "Секунды"},
    "assert_visible": {"label": "Проверить видимость", "target": "CSS или XPath", "value": None},
    "assert_text": {"label": "Проверить текст", "target": "CSS или XPath", "value": "Текст"},
    "assert_title": {"label": "Проверить title", "target": None, "value": "Текст"},
    "assert_url": {"label": "Проверить URL", "target": None, "value": "Часть URL"},
    "check_url_status": {"label": "Проверить HTTP-статус", "target": None, "value": "URL (пусто = текущий)"},
    "check_sitemap": {"label": "Проверить Sitemap", "target": "Лимит страниц", "value": "URL sitemap"},
}

def make_driver():
    opts = Options()
    if HEADLESS: opts.add_argument("--headless=new")
    opts.add_argument("--window-size=1366,900")
    opts.add_argument("--no-sandbox")
    opts.add_argument("--disable-dev-shm-usage")
    return webdriver.Chrome(options=opts)

def build_url(base_url, raw_url):
    raw_url = (raw_url or "").strip()
    if not raw_url: return base_url
    if raw_url.startswith(("http://", "https://")): return raw_url
    return urllib.parse.urljoin(base_url.rstrip("/") + "/", raw_url.lstrip("/"))

def parse_locator(target):
    if target.startswith(("//", "(")): return (By.XPATH, target)
    return (By.CSS_SELECTOR, target)

def input_with_mask(driver, el, text):
    driver.execute_script("arguments[0].scrollIntoView({block: 'center'});", el)
    try: el.click()
    except Exception: driver.execute_script("arguments[0].click();", el)
    time.sleep(0.1)
    el.send_keys(Keys.CONTROL, "a")
    el.send_keys(Keys.BACKSPACE)
    for ch in text:
        el.send_keys(ch)
        time.sleep(0.04)

def collect_sitemap_urls(sitemap_url, limit=50, seen=None):
    if seen is None: seen = set()
    if sitemap_url in seen or len(seen) > 10: return []
    seen.add(sitemap_url)
    resp = requests.get(sitemap_url, timeout=15, headers={"User-Agent": "Mozilla/5.0"})
    resp.raise_for_status()
    root = ET.fromstring(resp.content)
    for node in root.iter():
        if "}" in node.tag: node.tag = node.tag.split("}", 1)[1]
    urls = []
    for sm in root.findall(".//sitemap/loc"):
        if sm.text and len(urls) < limit: urls.extend(collect_sitemap_urls(sm.text.strip(), limit - len(urls), seen))
    for loc in root.findall(".//url/loc"):
        if loc.text:
            urls.append(loc.text.strip())
            if len(urls) >= limit: break
    return urls

def validate_sitemap(sitemap_url, limit):
    urls = collect_sitemap_urls(sitemap_url, limit)
    if not urls: raise AssertionError("Ссылки не найдены")
    bad = []
    sess = requests.Session()
    sess.headers.update({"User-Agent": "Mozilla/5.0"})
    for link in urls:
        try:
            r = sess.get(link, timeout=10, allow_redirects=True)
            if r.status_code >= 400: bad.append(f"{link} ({r.status_code})")
        except Exception: bad.append(f"{link} (Ошибка)")
    if bad: raise AssertionError(f"Ошибки: {', '.join(bad[:5])}")
    return f"Проверено {len(urls)}"

def run_step(driver, step, site):
    act = step["action"]
    target = (step.get("target") or "").strip()
    val = (step.get("value") or "").strip()
    timeout = site.get("timeout_sec") or TIMEOUT
    base = site.get("base_url") or ""
    wait = WebDriverWait(driver, timeout)

    if act == "open":
        url = build_url(base, val)
        driver.get(url)
        if "404 not found" in (driver.title or "").lower(): raise AssertionError(f"404 на {url}")
    elif act == "click":
        el = wait.until(EC.presence_of_element_located(parse_locator(target)))
        driver.execute_script("arguments[0].scrollIntoView({block: 'center'});", el)
        time.sleep(0.3)
        try:
            el.click()
        except Exception:
            driver.execute_script("arguments[0].click();", el)
    elif act == "type":
        el = wait.until(EC.presence_of_element_located(parse_locator(target)))
        driver.execute_script("arguments[0].scrollIntoView({block: 'center'});", el)
        time.sleep(0.5)
        try:
          el.click()
          el.clear()
          el.send_keys(val)
        except Exception:
          driver.execute_script("arguments[0].value = arguments[1];", el, val)
          driver.execute_script("arguments[0].dispatchEvent(new Event('input', {bubbles: true}));", el)

    elif act == "type_masked":
       el = wait.until(EC.presence_of_element_located(parse_locator(target)))
       driver.execute_script("arguments[0].scrollIntoView({block: 'center'});", el)
       time.sleep(0.5)
       try:
           input_with_mask(driver, el, val)
       except Exception:
           driver.execute_script("arguments[0].value = arguments[1];", el, val)
           driver.execute_script("arguments[0].dispatchEvent(new Event('input', {bubbles: true}));", el)
    elif act == "press_enter":
        wait.until(EC.visibility_of_element_located(parse_locator(target))).send_keys(Keys.ENTER)
    elif act == "wait":
        time.sleep(float(val or 1))
    elif act == "assert_visible":
        wait.until(EC.visibility_of_element_located(parse_locator(target)))
    elif act == "assert_text":
        time.sleep(1)
        page_text = driver.execute_script("return document.body.innerText;")
        if val not in page_text:
            raise AssertionError(f"Текст «{val}» не найден на странице. Фрагмент: {page_text[:200]}")
    elif act == "assert_title":
        wait.until(lambda d: val in d.title)
    elif act == "assert_url":
        wait.until(lambda d: val in d.current_url)
    elif act == "check_url_status":
        url = build_url(base, val) if val else driver.current_url
        r = requests.get(url, timeout=timeout)
        if r.status_code >= 400: raise AssertionError(f"HTTP {r.status_code}")
    elif act == "check_sitemap":
        sm = val or site.get("sitemap_url")
        return validate_sitemap(sm, int(target) if target.isdigit() else 50)

def save_step(run_id, pos, step, status, msg, ms):
    with db.get_conn() as conn:
        conn.execute("INSERT INTO run_steps (run_id, position, action, target, value, status, message, duration_ms) VALUES (%s,%s,%s,%s,%s,%s,%s,%s)",
            (run_id, pos, step["action"], step.get("target",""), step.get("value",""), status, msg, ms))

def finish_run(run_id, status, defects):
    with db.get_conn() as conn:
        conn.execute("UPDATE runs SET status=%s, defects_count=%s, finished_at=now() WHERE id=%s", (status, defects, run_id))

def run_scenario(run_id, scenario, site):
    steps = scenario.get("steps") or []
    policy_default = scenario.get("on_error") or site.get("default_on_error") or "stop"
    final_status, defects, aborted = "passed", 0, False
    driver = None

    try:
        try: driver = make_driver()
        except: pass

        for idx, step in enumerate(steps, start=1):
            if aborted:
                save_step(run_id, idx, step, "skipped", "Пропущен", 0)
                continue
            t0 = time.monotonic()
            st, msg = "passed", ""
            policy = step.get("on_error") or policy_default
            try:
                if driver is None and step["action"] not in ("check_sitemap", "check_url_status"):
                    raise RuntimeError("Браузер не запустился")
                run_step(driver, step, site)
            except TimeoutException: st, msg = "failed", "Таймаут"
            except Exception as e: st, msg = "failed", str(e)
            
            save_step(run_id, idx, step, st, msg, int((time.monotonic()-t0)*1000))
            if st == "failed":
                final_status, defects = "failed", defects + 1
                if policy == "stop": aborted = True
    finally:
        if driver: driver.quit()
        finish_run(run_id, final_status, defects)