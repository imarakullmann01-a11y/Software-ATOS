"""Small Robot Framework keyword library on top of Playwright.

The keyword names match SeleniumLibrary, so the suite can switch back to
SeleniumLibrary by changing one line in compass.robot if a matching
ChromeDriver is available.

Setup once:  pip install robotframework playwright  &&  playwright install chromium
"""
import os
import re

from playwright.sync_api import sync_playwright
from robot.api import logger
from robot.libraries.BuiltIn import BuiltIn


def _sel(locator):
    if locator.startswith("id:"):
        return "#" + locator[3:]
    if locator.startswith("css:"):
        return locator[4:]
    if locator.startswith("xpath:"):
        return "xpath=" + locator[6:]
    return locator


def _norm(text):
    return re.sub(r"\s+", " ", text or "").strip()


class CompassBrowser:
    ROBOT_LIBRARY_SCOPE = "GLOBAL"

    def __init__(self):
        self._pw = self._browser = self.page = None

    # --- browser -------------------------------------------------------
    def open_browser(self, url, browser="headlesschrome", options=None):
        self._pw = sync_playwright().start()
        self._browser = self._pw.chromium.launch(headless=browser.startswith("headless"))
        self.page = self._browser.new_page(viewport={"width": 1280, "height": 1100})
        self.go_to(url)

    def go_to(self, url):
        self.page.goto(url)

    def close_all_browsers(self):
        if self._browser:
            self._browser.close()
        if self._pw:
            self._pw.stop()

    # --- actions -------------------------------------------------------
    def click_button(self, locator):
        self.page.click(_sel(locator), timeout=5000)

    def input_text(self, locator, text):
        self.page.fill(_sel(locator), text)

    def execute_javascript(self, code):
        return self.page.evaluate("() => { %s }" % code)

    def capture_page_screenshot(self, filename):
        out = BuiltIn().get_variable_value("${OUTPUT DIR}")
        name = re.sub(r"[^A-Za-z0-9._/ -]", "", filename).replace(" ", "_")
        path = os.path.join(out, name)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        self.page.screenshot(path=path, full_page=True)
        logger.info('<img src="%s" width="700">' % name, html=True)

    # --- reads ---------------------------------------------------------
    def _text(self, locator):
        loc = self.page.locator(_sel(locator)).first
        loc.wait_for(state="attached", timeout=5000)
        return _norm(loc.text_content())

    def get_text(self, locator):
        return self._text(locator)

    def get_element_count(self, locator):
        return self.page.locator(_sel(locator)).count()

    # --- assertions ----------------------------------------------------
    def element_should_contain(self, locator, expected):
        actual = self._text(locator)
        if _norm(expected) not in actual:
            raise AssertionError("'%s' should contain '%s' but was '%s'" % (locator, expected, actual[:300]))

    def element_should_not_contain(self, locator, unexpected):
        actual = self._text(locator)
        if _norm(unexpected) in actual:
            raise AssertionError("'%s' should not contain '%s'" % (locator, unexpected))

    def element_text_should_be(self, locator, expected):
        actual = self._text(locator)
        if actual != _norm(expected):
            raise AssertionError("'%s' text should be '%s' but was '%s'" % (locator, expected, actual))

    def page_should_contain_element(self, locator, message=None):
        if self.get_element_count(locator) == 0:
            raise AssertionError(message or "Page should contain '%s'" % locator)

    def page_should_not_contain_element(self, locator, message=None):
        if self.get_element_count(locator) > 0:
            raise AssertionError(message or "Page should not contain '%s'" % locator)

    def wait_until_element_is_visible(self, locator):
        self.page.locator(_sel(locator)).first.wait_for(state="visible", timeout=5000)
