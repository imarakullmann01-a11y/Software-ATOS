# Verification suite (Tool 1: Robot Framework · Tool 2: GitHub Actions)

Robot Framework suite for the core workflow "Find the right process" (Lecture 4).
System under test: `prototype/index.html`.

## Setup (once)

| Linux / macOS | Windows (PowerShell) |
| --- | --- |
| `pip install -r requirements.txt` | `py -m pip install -r requirements.txt` |
| `python -m playwright install chromium` | `py -m playwright install chromium` |

## Run (from the repository root)

| Linux / macOS | Windows (PowerShell) |
| --- | --- |
| `robot --outputdir results tests/` | `py -m robot --outputdir results tests/` |

- Only one criterion: add `--include AC-01` (or `AC-02`)
- Only risk cases: add `--include risk`
- Against GitHub Pages: add `--variable "URL:https://<user>.github.io/<repo>/prototype/"`

Open `results/report.html` for the summary and `results/log.html` for each step
with its screenshot (`results/screens/`).

The suite uses Playwright's Chromium engine in headless mode. Test teardown takes a
screenshot of every case, including failed ones; screenshot names are cleaned of
punctuation, so they are valid file names on Windows too. Robot continues after a
failed test and exits with the number of failed tests (0 = all passed).

GitHub Actions (`.github/workflows/robot-tests.yml`) runs exactly this command on
every push and pull request and attaches `results/` to the run as an artifact.
How the two tools work together: Robot checks the behaviour, GitHub Actions runs
Robot on every saved revision and keeps the report next to that commit.

## Reproduce v1 and v2 (before/after evidence)

The suite in `tests/` is the same for all revisions; only `prototype/index.html` differs.
Each revision is checked out into its own folder, so the branch you work on stays untouched:

```
git fetch origin --tags
git worktree add ../atos-v1 v1-before-fix     # = commit 697324a
git worktree add ../atos-v2 37b137b

robot --outputdir results-v1 ../atos-v1/tests
robot --outputdir results-v2 ../atos-v2/tests
```

The v1 run ends with exit code 4 – that is the expected result (TC-10 – TC-13), not a setup error.
Do **not** write into the existing `Evidence/` run folders; use a new `Evidence/v2/runN/` folder.

## Actual results

| Revision | Commit | Run | Result | Evidence |
| --- | --- | --- | --- | --- |
| v1 (before fix) | `697324a` (tag `v1-before-fix`) | run1, 07.12.2026 | 15 tests, **11 passed, 4 failed** (TC-10 – TC-13 = D-1 – D-4) | `Evidence/v1/run1` |
| v1 (before fix) | `697324a` | run2, 07.12.2026 | 15 tests, **11 passed, 4 failed** (same four) | `Evidence/v1/run2` |
| v2 (after fix) | `37b137b` | run1, 09.12.2026, Linux | 15 tests, **15 passed** | `Evidence/v2/run1` |
| v2 demo candidate | `1ba552c` | run2, 09.12.2026, Mehmet, own Windows machine (Python 3.13.7, Robot 7.5.1, Playwright 1.63.0, Chromium 153.0.8010.12), from a ZIP download of `main`, prototype sha256 `8650cb78…` | 15 tests, **15 passed** | `Evidence/v2/run2` |
| v2 demo candidate | `1ba552c` | 09.12.2026, Linux | 15 tests, **15 passed** | `Evidence/v2/demo-1ba552c` |

Per-test inputs, expected and actual values: [`docs/verification/traceability.md`](../docs/verification/traceability.md).
TC-10 – TC-13 stay in the suite as regression tests.

## Notes

- `CompassBrowser.py` is a small Playwright wrapper with the same keyword names
  as SeleniumLibrary.
- TC-08 and TC-15 change data in memory via JavaScript to reach the 9/10 and
  60 s / 4-of-5 boundaries. They check the decision rule, not real user sessions.
- TC-16 (5-participant usability session, AC-02) is **manual and not part of this suite**.
  Protocol: `docs/verification/usability-AC-02.md` (`archive/planning/run-instruction.pdf` describes v1 and is
  outdated). Simulated personas are not evidence.
