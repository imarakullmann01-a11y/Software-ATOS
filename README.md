# 🧭 Atos Compass

**Find the right internal process in seconds.**
Employees describe a workplace need in everyday language. Atos Compass matches it to a verified process record and shows prerequisites, next steps and the correct (mock) tool.

> ⚠️ Prototype with synthetic data. No real Atos systems are connected.

| | |
| --- | --- |
| **Course** | Werkzeuge und Methoden der Softwareentwicklung · DHBW Mannheim |
| **Lecturer** | Dr.-Ing. Pablo Antonino |
| **Team** | Imara (project manager) · Malik · Mehmet · Annika |
| **Status** | Midpoint 07.12.2026 · version `v1-before-fix` |

## Core workflow
**Describe → Interpret → Match → Review → Continue**

- **UC1** – Find a process by describing the request in everyday language
- **UC2** – Open a process directly via the category list

## Acceptance criteria
| ID | Criterion | How we check it |
| --- | --- | --- |
| AC1 | ≥ 9/10 labelled requests open the correct process ID with all required fields | Robot Framework in GitHub Actions |
| AC2 | ≥ 4/5 first-time users find the correct next action in ≤ 60 s without help | Usability test (Evidence tab) |

## Run the prototype
Open [`prototyp1/index.html`](prototyp1/index.html) in any browser – no installation needed.

## Verify
```bash
pip install "robotframework>=7.0,<8" "robotframework-seleniumlibrary>=6.3,<7"
robot --outputdir results Tests/
```
GitHub Actions runs the same tests on every push. Reports are attached to each run under *Artifacts*.

## Evidence & known issues
- 🐞 [Issue #1](../../issues/1) – Confident wrong match: generic keywords outweigh specific ones
- 📁 Screenshots and reports: [`Evidence/`](Evidence/)
- 📄 Assignment 1 (project brief + reflections): [`docs/Assignment-1/`](docs/Assignment-1/)

## Next steps
1. Fix keyword weighting (issue #1) → pipeline green → tag `v2-after-fix`
2. Run the usability check (AC2) with 5 participants
3. Final submission 12.12.2026 · demo 16.12.2026
