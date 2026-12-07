# Atos Compass – verification suite (Lecture 4)

Robot Framework suite for the core workflow "Find the right process".
Source of truth: `index.html` (prototype v1, tag `v1-before-fix`).

## Setup (once)

```
pip install robotframework playwright
playwright install chromium
```

Put the `tests/` folder next to `index.html` in the repository root.

## Run

```
robot --outputdir results tests/compass.robot
```

Against GitHub Pages instead of the local file:

```
robot --variable URL:https://<user>.github.io/<repo>/ --outputdir results tests/compass.robot
```

Only one criterion: `robot --include AC-01 ...` or `--include AC-02`.
Only risk cases: `--include risk`.

Open `results/report.html` for the summary and `results/log.html` for each step
with its screenshot (`results/screens/`).

## Expected result on v1-before-fix

15 tests, 11 passed, 4 failed. The 4 failures are the risk cases TC-10 to TC-13
(known defects outside the 10 labelled requests). They should pass after the fix
and then stay in the suite as regression tests.

## Notes

- `CompassBrowser.py` is a small Playwright wrapper with the same keyword names
  as SeleniumLibrary. If you have a ChromeDriver that matches your Chrome, you can
  replace the `Library` line with `Library    SeleniumLibrary`.
- TC-08 and TC-15 change data in memory via JavaScript (expected IDs, recorded
  runs) to reach the 9/10 and 60 s / 4-of-5 boundaries. They check the decision
  rule, not real user sessions. The page reloads before every test.
- The 5-participant usability session (AC-02) cannot be automated.
