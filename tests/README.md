# Verification suite (Tool 1: Robot Framework · Tool 2: GitHub Actions)

Robot Framework suite for the core workflow "Find the right process" (Lecture 4).
System under test: `prototype/index.html`.

## Setup (once; Windows PowerShell)

```
py -m pip install -r requirements.txt
```

```
py -m playwright install chromium
```

## Run (from the repository root; Windows PowerShell)

```
py -m robot --outputdir results tests/
```

- Only one criterion: `py -m robot --include AC-01 --outputdir results tests/` (or `AC-02`)
- Only risk cases: add `--include risk`
- Against GitHub Pages: `py -m robot --variable "URL:https://<user>.github.io/<repo>/prototype/" --outputdir results tests/`

Open `results/report.html` for the summary and `results/log.html` for each step
with its screenshot (`results/screens/`).

The suite uses Playwright's Chromium engine in headless mode. The local default
URL is resolved as a filesystem path, so spaces and Windows path separators are
handled correctly. Test teardown captures a screenshot for each case, including
failed cases. Screenshot names are sanitized, so punctuation in a test name
cannot create an invalid Windows filename. Robot continues to later cases after
an individual test failure and returns a nonzero exit status if any test fails.

GitHub Actions (`.github/workflows/robot-tests.yml`) runs the suite on every push
and pull request and attaches `results/` to the run as an artifact.

## Expected result

| Revision | Result |
| --- | --- |
| `v1-before-fix` (tag `Beforebug`) | 15 tests, 11 passed, 4 failed (TC-10 – TC-13, known defects D-1 – D-4) |
| `v2-after-fix` run 1 | 15 tests, 15 passed; TC-10 – TC-13 pass as regression tests |
| `v2-after-fix` independent run 2 | 15 tests, 15 passed; Windows, Python 3.13.7, Robot Framework 7.5.1, Playwright 1.63.0, Chromium 153.0.8010.12 |

The independent run 2 evidence is stored in `Evidence/v2/run2/` (report, log,
output XML and 15 screenshots). It was generated with:

```
robot --outputdir Evidence/v2/run2 tests/
```

Keep historical run folders unchanged. Use a new `Evidence/v2/runN/` folder for
future runs. Regression outcomes and screenshot links are in
`docs/verification/traceability.md`.

## Notes

- `CompassBrowser.py` is a small Playwright wrapper with the same keyword names
  as SeleniumLibrary.
- TC-08 and TC-15 change data in memory via JavaScript to reach the 9/10 and
  60 s / 4-of-5 boundaries. They check the decision rule, not real user sessions.
- TC-16 (5-participant usability session, AC-02) cannot be automated, see
  `docs/verification/run-instruction.pdf` and `docs/verification/usability-AC-02.md`.
