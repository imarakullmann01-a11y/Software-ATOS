# Verification suite (Tool 1: Robot Framework · Tool 2: GitHub Actions)

Robot Framework suite for the core workflow "Find the right process" (Lecture 4).
System under test: `prototype/index.html`.

## Setup (once)

```
pip install -r requirements.txt
python -m playwright install chromium
```

## Run (from the repository root)

```
robot --outputdir results tests/
```

- Only one criterion: `robot --include AC-01 --outputdir results tests/` (or `AC-02`)
- Only risk cases: `--include risk`
- Against GitHub Pages: `--variable URL:https://<user>.github.io/<repo>/prototype/`

Open `results/report.html` for the summary and `results/log.html` for each step
with its screenshot (`results/screens/`).

GitHub Actions (`.github/workflows/robot-tests.yml`) runs exactly this command on
every push and pull request and attaches `results/` to the run as an artifact.
How the two tools work together: Robot checks the behaviour, GitHub Actions runs
Robot on every saved revision and keeps the report next to that commit.

## Expected result

| Revision | Result |
| --- | --- |
| `v1-before-fix` (tag `Beforebug`) | 15 tests, 11 passed, 4 failed (TC-10 – TC-13, known defects D-1 – D-4) |
| `v2-after-fix` | target: 15 passed; TC-10 – TC-13 stay as regression tests |

## Notes

- `CompassBrowser.py` is a small Playwright wrapper with the same keyword names
  as SeleniumLibrary.
- TC-08 and TC-15 change data in memory via JavaScript to reach the 9/10 and
  60 s / 4-of-5 boundaries. They check the decision rule, not real user sessions.
- TC-16 (5-participant usability session, AC-02) cannot be automated, see
  `docs/verification/run-instruction.pdf` and `docs/verification/usability-AC-02.md`.
