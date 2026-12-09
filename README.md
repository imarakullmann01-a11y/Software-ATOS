# 🧭 Atos Compass

**Find the right internal process in seconds.**
Employees describe a workplace need in everyday language. Atos Compass matches it to a verified process record and shows prerequisites, next steps and the correct (mock) tool.

> ⚠️ Prototype with synthetic data. No real Atos systems are connected.

| | |
| --- | --- |
| **Course** | Werkzeuge und Methoden der Softwareentwicklung · DHBW Mannheim |
| **Lecturer** | Dr.-Ing. Pablo Antonino |
| **Team** | Imara (project manager) · Malik · Mehmet · Annika |
| **Status** | Midpoint 07.12.2026 · version `v1-before-fix` (tag `Beforebug`) |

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
The version is chosen by tag: `v1-before-fix` (= `Beforebug`) before the fix, `v2-after-fix` after the fix.

## Verify
```bash
pip install -r requirements.txt
python -m playwright install chromium
robot --outputdir results tests/
```
Expected on `v1-before-fix`: 15 tests, 11 passed, 4 failed (TC-10 – TC-13 = known defects of issue #1).
GitHub Actions ([workflow](.github/workflows/robot-tests.yml)) runs the same command on every push and pull request; the report is attached to each run under *Artifacts*. Details: [`tests/README.md`](tests/README.md).

## Evidence & known issues
- 🐞 [Issue #1](../../issues/1) – Confident wrong match: generic keywords outweigh specific ones
- 📁 Screenshots and reports: [`Evidence/`](Evidence/) (`v1/` before, `v2/` after the fix)
- ✅ Verification (Lecture 4): [`docs/verification/`](docs/verification/) – verification suite PDF, traceability matrix, run instruction, AC-02 session
- 🧭 Design decision: [`docs/adr/`](docs/adr/)
- 📦 Submission: [`docs/submission/`](docs/submission/) – evidence record, AI use, contribution summary, release decision
- 🎤 Demo: [`docs/presentation/`](docs/presentation/)
- 📄 Assignment 1 (project brief + reflections): [`docs/Assignment-1/`](docs/Assignment-1/)
- 🗂️ Team plan and to-do: [`docs/PROJEKTPLAN_TODO.md`](docs/PROJEKTPLAN_TODO.md)

## Next steps
1. Fix keyword weighting (issue #1) → pipeline green → tag `v2-after-fix`
2. Run the usability check (AC2) with 5 participants
3. Final submission 15.12.2026, 18:00 (course shared folder) · demo 16.12.2026
