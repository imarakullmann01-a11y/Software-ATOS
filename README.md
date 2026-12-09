# 🧭 Atos Compass

**Find the right internal process in seconds.**
Employees describe a workplace need in everyday language. Atos Compass matches it to a verified process record and shows prerequisites, next steps and the correct (mock) tool.

> ⚠️ Prototype with synthetic data. No real Atos systems are connected.

| | |
| --- | --- |
| **Course** | Werkzeuge und Methoden der Softwareentwicklung · DHBW Mannheim |
| **Lecturer** | Dr.-Ing. Pablo Antonino |
| **Team** | Imara (project manager) · Malik · Mehmet · Annika |
| **Status** | v2 (fix for issue #1, commit `37b137b`) on `main` since 09.12.2026 · review, tags and AC-02 still open — see [release decision](docs/submission/RELEASE_DECISION.md) |

## Core workflow
**Describe → Interpret → Match → Review → Continue**

- **UC1** – Find a process by describing the request in everyday language
- **UC2** – Open a process directly via the category list

## Acceptance criteria
| ID | Criterion | How we check it |
| --- | --- | --- |
| AC-01 | ≥ 9/10 labelled requests open the correct process ID with all required fields | Robot Framework in GitHub Actions (`tests/`) |
| AC-02 | ≥ 4/5 first-time users find the correct next action in ≤ 60 s without help | Usability session with 5 users ([run instruction](docs/verification/run-instruction.pdf)) |

## Run the prototype
Open [`prototype/index.html`](prototype/index.html) in any browser – no installation needed.
| Version | Revision | Status |
| --- | --- | --- |
| v1 – before the fix | commit `697324a` (tag `Beforebug` = `73a663a`, tag `v1-before-fix` to be created) | 4 known defects D-1 – D-4 |
| v2 – after the fix | commit `37b137b` on `main` (tag `v2-after-fix` after review) | D-1 – D-4 fixed |
| **Demo version** | commit `1ba552c` (fix + regression view + refactor), tag `v2-after-fix` after review | see [`RELEASE_DECISION.md`](docs/submission/RELEASE_DECISION.md) |

To run an older version: `git checkout <tag or commit>` and open `prototype/index.html` again.

## Verify
Requirements: Python 3.12, Git. From the repository root:
```bash
pip install -r requirements.txt          # Robot Framework 7.5.1 + Playwright 1.63.0
python -m playwright install chromium    # on Linux CI: --with-deps chromium
robot --outputdir results tests/
```
Open `results/report.html` for the result.

| Revision | Expected result |
| --- | --- |
| v1 (`697324a`) | 15 tests, 11 passed, 4 failed (TC-10 – TC-13 = known defects of issue #1) |
| v2 (`37b137b` fix, `1ba552c` demo version = current `main`) | 15 tests, 15 passed |

TC-16 (AC-02) is a manual usability session and is not part of the automated suite.
GitHub Actions ([workflow](.github/workflows/robot-tests.yml)) runs the same command on every push and pull request; the report is attached to each run under *Artifacts*. Details: [`tests/README.md`](tests/README.md).

## Evidence & known issues
- 🐞 [Issue #1](../../issues/1) – Confident wrong match: generic keywords outweigh specific ones (fixed in v2, see [ADR-01](docs/adr/ADR-01-keyword-weighting.md))
- 📁 Screenshots and reports: [`Evidence/`](Evidence/) (`v1/` before, `v2/` after the fix)
- ✅ Verification (Lecture 4): [`docs/verification/`](docs/verification/) – verification suite PDF, traceability matrix, run instruction, AC-02 session
- 🧭 Design decision: [`docs/adr/`](docs/adr/)
- 📦 Submission: [`docs/submission/`](docs/submission/) – evidence record, AI use, contribution summary, release decision
- 🎤 Demo: [`docs/presentation/`](docs/presentation/)
- 📄 Assignment 1 (project brief + reflections): [`docs/Assignment-1/`](docs/Assignment-1/)
- 🗂️ Team plan and to-do: [`docs/PROJEKTPLAN_TODO.md`](docs/PROJEKTPLAN_TODO.md)

## Known limitations
- Synthetic data only; matching is rule-based keyword scoring (no AI at runtime).
- Only three generic context keywords ("access to", "home office", "hours") are down-weighted; new generic phrases can cause wrong matches again.
- The header logo path `assets/atos-logo-white.png` does not exist, so a text fallback is shown.
- Automated tests run in Chromium only; TC-08 and TC-15 inject test data in memory.

## Next steps
1. Review the v2 change (`697324a..1ba552c`, #20), set tags `v1-before-fix` and `v2-after-fix`
2. Run the usability check (AC-02) with 5 participants on `v2-after-fix`
3. Final submission 15.12.2026, 18:00 (course shared folder) · demo 16.12.2026
