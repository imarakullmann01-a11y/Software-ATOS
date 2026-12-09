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

## Reproduce v1 and v2 (before/after evidence, ATOS-06)

The suite in `tests/` is the same for both revisions; only `prototype/index.html` differs.
Each revision is checked out into its own folder, so the branch you work on stays untouched.
Run from the repository root (Python 3.12+, setup above done once):

```
git fetch origin
git worktree add ../atos-v1 697324a
git worktree add ../atos-v2 37b137b

python -m robot --outputdir results-v1 ../atos-v1/tests
python -m robot --outputdir Evidence/v2/run2 ../atos-v2/tests
```

`robot` exits with the number of failed tests, so the v1 run ends with exit code 4 – that is
the expected result, not a setup error. Do **not** write into `Evidence/v1/` (existing evidence).

> ⚠️ The tag `v1-before-fix` currently points to `e1f5c80`, whose prototype already contains the
> fix (15/15). Use commit `697324a` for v1 until the tag is corrected.

## Actual results

| Revision | Commit | Run | Result | Evidence |
| --- | --- | --- | --- | --- |
| v1 (before fix) | `697324a` | run1, 07.12.2026 | 15 tests, **11 passed, 4 failed** (TC-10 – TC-13 = D-1 – D-4) | `Evidence/v1/run1` |
| v1 (before fix) | `697324a` | run2, 07.12.2026 | 15 tests, **11 passed, 4 failed** (same four) | `Evidence/v1/run2` |
| v2 (after fix) | `37b137b` | run1, 09.12.2026 | 15 tests, **15 passed, 0 failed** | `Evidence/v2/run1` |
| v2 (after fix) | `37b137b` | run2 | **not run yet** – second team member, own machine | `Evidence/v2/run2` |

Per-test inputs, expected and actual values: `docs/verification/traceability.md`.
TC-10 – TC-13 stay in the suite as regression tests.

## Notes

- `CompassBrowser.py` is a small Playwright wrapper with the same keyword names
  as SeleniumLibrary.
- TC-08 and TC-15 change data in memory via JavaScript to reach the 9/10 and
  60 s / 4-of-5 boundaries. They check the decision rule, not real user sessions.
- TC-16 (5-participant usability session, AC-02) is **manual and not part of this suite**.
  Status: **not run**. Protocol: `docs/verification/usability-AC-02.md`
  (`run-instruction.pdf` describes v1 and is outdated). The simulated pilot is not evidence.
