# 🧭 Atos Compass

**Find the right internal process in seconds.**
Employees describe a workplace need in everyday language. Atos Compass matches it to a verified process record and shows prerequisites, next steps and the correct (mock) tool.

> ⚠️ Prototype with synthetic data. No real Atos systems are connected. Matching is rule-based; there is no AI inside the product.

| | |
| --- | --- |
| **Course** | Werkzeuge und Methoden der Softwareentwicklung · DHBW Mannheim |
| **Lecturer** | Dr.-Ing. Pablo Antonino |
| **Team** | Imara Kullmann · Malik Logan · Mehmet Altun · Annika Krüger ([roles](#team)) |
| **Demo version** | tag `v2-after-fix` = commit `1ba552c` (reviewed in #20) |
| **Status** | v2 fixes issue #1 (15/15 automated tests) · see [release decision](docs/submission/RELEASE_DECISION.md) |

## Quick start
0. To see exactly the demo version: `git checkout v2-after-fix` (`main` also contains the later logo fix #26 and UI refactor #27; matching is unchanged).
1. Open [`prototype/index.html`](prototype/index.html) in any browser – no installation, no server.
2. Type a request, e.g. *"I need a new laptop"*, and click **Find process**.
3. Check the result in the **Evidence** tab: *Run all 10 requests* (AC-01) and the regression check.

## Core workflow
**Describe → Interpret → Match → Review → Continue**

- **UC1** – Find a process by describing the request in everyday language
- **UC2** – Open a process directly via the category list

## Acceptance criteria
| ID | Criterion | How we check it |
| --- | --- | --- |
| AC-01 | ≥ 9/10 labelled requests open the correct process ID with all required fields | Robot Framework suite (TC-01 – TC-15), run by GitHub Actions on every push and pull request |
| AC-02 | ≥ 4/5 first-time users find the correct next action (confirm P01) in ≤ 60 s without help Usability session (TC-16), **simulated with 5 fictional personas, not real users**: [protocol](docs/verification/usability-AC-02.md) |

## Versions
| Version | Revision | Result |
| --- | --- | --- |
| v1 – before the fix | tag `v1-before-fix` = commit `697324a` | 11 passed / 4 failed – known defects D-1 – D-4 |
| v2 – the fix | commit `37b137b` | 15/15 passed |
| **v2 – demo version** | tag **`v2-after-fix`** = commit **`1ba552c`** (fix + regression view + refactor) | 15/15 passed |

Run another version: `git checkout <tag or commit>`, then open `prototype/index.html` again.

## Verify (reproduce the test results)
Requirements: Python 3.12 and Git. From the repository root:
```bash
pip install -r requirements.txt          # Robot Framework 7.5.1 + Playwright 1.63.0
python -m playwright install chromium    # on Linux CI: --with-deps chromium
robot --outputdir results tests/
```
Open `results/report.html` (summary) or `results/log.html` (every step, with screenshots).

| Revision | Expected result |
| --- | --- |
| v1 (`697324a`) | 15 tests, 11 passed, 4 failed (TC-10 – TC-13 = known defects of issue #1) |
| v2 (tag `v2-after-fix` = `1ba552c`) | 15 tests, 15 passed |

A failing test makes `robot` exit with a non-zero code. TC-16 (AC-02) is a manual session and not part of the automated suite.

**How the two tools work together:** Robot Framework checks the behaviour of the prototype in a real browser (Playwright, Chromium). GitHub Actions ([workflow](.github/workflows/robot-tests.yml)) runs exactly the command above on every push and pull request, fails the job if a test fails and stores the report as an artifact on that commit. Details: [`tests/README.md`](tests/README.md).

## Traceability: from criterion to evidence
**AC-01 → Issue #1 → [ADR-01](docs/adr/ADR-01-keyword-weighting.md) → commits `37b137b` … `1ba552c` → CI run → [Evidence record](docs/submission/EVIDENCE_RECORD.md)**

- 🐞 [Issue #1](../../issues/1) – Confident wrong match: a context keyword ("access to", "home office") outweighed the object ("vpn", "laptop")
- 🧭 Design decision and rejected alternative: [`docs/adr/`](docs/adr/)
- 📁 Reports and screenshots before/after: [`Evidence/`](Evidence/) (`v1/` before, `v2/` after the fix)
- ✅ Verification (Lecture 4): [`docs/verification/`](docs/verification/) – verification suite, traceability matrix, run instruction, AC-02 protocol
- 📦 Submission: [`docs/submission/`](docs/submission/) – evidence record, AI use, contribution summary, release decision
- 🎤 Demo: [`docs/presentation/`](docs/presentation/)
- 📄 Assignment 1 (project brief and reflections): [`docs/Assignment-1/`](docs/Assignment-1/)

## Repository structure
```
prototype/                 prototype (index.html) with synthetic process data P01 – P10
tests/                     Robot Framework suite + Playwright browser library
.github/workflows/         GitHub Actions: runs tests/ on every push and pull request
requirements.txt           pinned tool versions
Evidence/                  test reports and screenshots per version
docs/                      verification, ADR, submission documents, presentation, team plan
archive/                   earlier drafts and the old Selenium suite (not used)
```

## Known limitations
- Synthetic data only; matching is rule-based keyword scoring.
- Only three generic context keywords ("access to", "home office", "hours") are down-weighted; new generic phrases can cause wrong matches again.
- Synonyms such as "computer", "PC", "Rechner" or "MacBook" are not recognised; users then need the category list.
- Plural forms are not recognised since the whole-word fix 37b137b: "I need new laptops", "I need access to applications" and "book trainings" return no match (v1 matched them). Found in review #20, accepted for the demo (no further change to `prototype/`), fix candidate for the next iteration: also match keyword + "s"/"es".
- Automated tests run in Chromium only; TC-08 and TC-15 inject test data in memory.

## Team
| Member | Area |
| --- | --- |
| Imara Kullmann | Versioning, engineering documentation, release and submission |
| Malik Logan | Matching logic, regression checks, code quality |
| Mehmet Altun | Robot Framework, GitHub Actions, test evidence |
| Annika Krüger | Usability validation (AC-02), presentation, demo |

Who did what, including how AI assistants were used: [`CONTRIBUTION_SUMMARY.md`](docs/submission/CONTRIBUTION_SUMMARY.md) · [`AI_USAGE.md`](docs/submission/AI_USAGE.md) · old team plan (German, archived): [`archive/planning/PROJEKTPLAN_TODO.md`](archive/planning/PROJEKTPLAN_TODO.md)

## Dates
- Final submission: **15.12.2026, 18:00** (course shared folder)
- Demo: **16.12.2026** (15 min + 5 min Q&A)
