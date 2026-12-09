# AC-02 simulated pilot walkthrough (NOT user evidence)

> **This is a simulation, not a usability test.** The five personas below are fictional.
> Their inputs were entered into the real prototype by a script, and the application responses are real.
> **All times are model estimates**, not measurements. This document must **not** be used as
> evidence for AC-02 or TC-16. Its purpose is to prepare the real session with five first-time users
> (`docs/verification/usability-AC-02.md`).

## Setup

| Field | Value |
| --- | --- |
| Revision | `main` @ `37b137b` (v2, includes fix for D-1 – D-4); input probes re-checked on `1ba552c` (09.12.2026), identical responses |
| File | `prototype/index.html` |
| Driver | Playwright (Chromium, headless), script-controlled |
| Task | "You need a laptop for a new project. Use Atos Compass to find the correct next action." |
| Correct action | Confirm P01 |

**Time estimate model** (keystroke-level, scaled by persona speed factor): read task 6 s, orient on screen 4 s, 0.3 s per typed character, 1.5 s per click, 5 s to read a result and decide.

## Personas and walkthrough

| ID | Persona | Path chosen | What the app showed (real) | Confirmed | Est. time | Simulated result |
| --- | --- | --- | --- | --- | --- | --- |
| P-A | Lena, 22, business informatics, very tech-savvy | Clicks example chip "I need a new laptop" | P01 record, matched on "laptop", confidence 70 % | P01 | ~14 s | success |
| P-B | Jonas, 24, mechanical engineering, types in German | Types "Ich brauche einen Laptop für ein neues Projekt" | P01 record, matched on "laptop", confidence 70 % | P01 | ~33 s | success |
| P-C | Sophie, 27, working student HR, average IT skills | Types task wording "I need a laptop for a new project" | P01 record, matched on "laptop", confidence 70 % | P01 | ~29 s | success |
| P-D | Ahmed, 23, exchange student, prefers menus | Categories → IT Hardware | P01 record, "Opened from category list" | P01 | ~28 s | success |
| P-E | Clara, 30, part-time MBA, low IT affinity | Types "equipment for new project", then picks category chip IT Hardware | First: "No verified match found", category chips offered; then P01 record | P01 | ~49 s | success (close to limit) |

Simulated outcome: 5/5. This number has **no evidential value**, because the personas' paths were chosen by the team.

## Additional input probes (real app responses)

Plausible wordings a real participant might type:

| Input | App response |
| --- | --- |
| notebook for new project | P01 (matched on "notebook") |
| neues Notebook | P01 |
| hardware for project | P01 |
| new device for project | P01 (confidence 80 %) |
| work laptop | P01 |
| laptop for home office | P01 (confidence 65 %) – D-2 is fixed |
| **I need a new computer** | **No verified match** → category chips |
| **new PC** | **No verified match** → category chips |
| **Ich brauche einen Rechner** | **No verified match** → category chips |
| **MacBook** | **No verified match** → category chips |
| **I need equipment** | **No verified match** → category chips |
| I need a laptop and software for my new project | Ambiguous: IT Hardware / Software Access |

## Findings for the real session

1. **Synonym risk:** "computer", "PC", "Rechner" and "MacBook" are not recognised. Participants who avoid the word "laptop" need the fallback via category chips, which costs about 15–20 s. This is the most likely cause of a run exceeding 60 s.
2. **Task card wording primes the solution:** the card contains the word "laptop", so most participants will probably type it. This makes the task easier and should be named as a limitation; do **not** change the card now, because AC-02 is defined with this wording.
3. **Fallback works:** a no-match always offers the category chips, and IT Hardware leads directly to P01. Watch whether real participants notice the chips.
4. **Example chip shortcut:** "I need a new laptop" is offered as an example on the start screen. Fast participants may click it instead of typing. Record this in the observations.
5. **Confirmation step:** every path ends on the record; the run only succeeds once *Confirm & open tool* is clicked. Watch whether participants stop at the record without confirming.

## What this pilot does not show

- Real reading speed, hesitation, misunderstanding of the UI, or whether people notice the chips
- Whether participants trust the "confidence" value or the "Verified record" banner
- Any result for AC-02
