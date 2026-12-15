# AC-02 usability session (TC-16) – protocol and results
> **Status 15.12.2026: SIMULATED, not a real user test.** With the lecturer's approval, AC-02 was evaluated with five fictional personas (see `usability-AC-02-simulated-pilot.md`). Their inputs were entered into the real prototype; the app responses are real, the **times are estimates**. A session with real first-time users was not run.

| Field | Value |
| --- | --- |
| **Criterion (AC-02)** | ≥ 4 of 5 first-time users find the correct next action within 60 s without assistance |
| **Quality characteristic** | ISO/IEC 25010 Interaction capability (learnability, operability) |
| **Correct action** | Confirm process **P01** ("Request a laptop or hardware") via *Confirm & open tool* |
| **Revision under test** | tag `v2-after-fix` = commit [`1ba552c`](https://github.com/imarakullmann01-a11y/Software-ATOS/commit/1ba552ca5a5d0a4c611202910ebf95a693a60b78) (demo version; `main` contains later commits #26, #27) |
| **Date / place** | 09.12.2026 , Mannheim |
| **Moderator** | … (Annika) · **Note-taker:** … |
| **Procedure source** | this file only – `run-instruction.pdf` describes v1 and is outdated for this session |
| **Preparation** | `usability-AC-02-simulated-pilot.md` (simulation, **not evidence**) |

## Quality scenario (Lecture 2)

| Part | Value |
| --- | --- |
| Source | first-time user (student, never saw Atos Compass) |
| Stimulus | task card "You need a laptop for a new project. Use Atos Compass to find the correct next action." |
| Environment | prototype v2, start screen *Home*, empty input, one laptop, Chromium-based browser |
| Response | user confirms P01 |
| Measure | ≤ 60.0 s, no help; pass if ≥ 4/5 runs succeed |

## 1 · Participant eligibility

- Has **never** seen or used Atos Compass (not a team member, not in a demo or pitch session).
- Not told anything about the prototype, its keywords or the example chips beforehand.
- Adult, participates voluntarily, may stop at any time.
- Recorded only as an anonymised ID (U1 – U5). No names, no e-mail, no photos of people.

## 2 · Setup and initial state (same for every participant)

1. Open `prototype/index.html` of the revision under test in a fresh browser window (100 % zoom).
2. **Before the first participant:** Evidence tab → *Reset prototype* once (empty run list).
3. Each run starts on **Home**, empty search field, no record open, step 1 *Describe* highlighted.
4. Task card printed or on paper, wording exactly as above. Moderator reads nothing else aloud.

## 3 · Standard instruction (read aloud, word for word)

> "Thank you for helping. We are testing the prototype, not you. Please read the card and solve the
> task on your own. I cannot help you during the task. Say 'done' when you think you are finished."

## 4 · Timing rules

| Event | Action |
| --- | --- |
| **Start** | Moderator clicks Evidence → *Start timing (task appears)*, switches to Home and hands over the card at the same moment |
| **Stop – success path** | Timer stops automatically when the participant clicks *Confirm & open tool* |
| **Stop – other** | Participant gives up, says "done" without confirming, or confirms a wrong process → moderator clicks *Stop manually* |
| **Limit** | 60.0 s. A run that is still open at 60 s is a failure; the moderator lets it finish (max. 120 s) only to observe, then stops |
| **Boundary** | 60.0 s = success, 60.1 s = failure (same rule as TC-15) |

## 5 · Assistance rules

Counts as **assistance → run fails** (tick *Moderator help was required* before the run stops):
- any hint about where to click, what to type, or which word to use
- answering a question about the task or the UI ("Is this right?", "Where do I confirm?")
- pointing at the screen, nodding, or other non-verbal confirmation

**Not** assistance: repeating the task card word for word once, if asked.

## 6 · Success / failure definition

A run is **successful** only if all three hold:
1. the participant confirms **P01** (*Confirm & open tool* on the P01 record),
2. time ≤ 60.0 s,
3. no assistance.

Every path is allowed (typed request, example chip, category list). Stopping on the record without
confirming is a **failure** (watch for this, see pilot finding 5).

## 7 · Between participants

- Close the mock tool tab/overlay, clear the search field, return to Home.
- **Do not reload the page and do not click *Reset prototype*** – both delete the recorded runs.
- After the 5th run: take a **screenshot of the Evidence tab** (all five runs + automatic decision)
  → save as `Evidence/v2/ac02-evidence-tab.png`.
  
## 8 · Simulated runs (fictional personas – NOT real participants)

| # | ID | Est. time (s) | Path (typed text / chip / category) | Process confirmed | Help needed | Success | Persona / observation |

| # | ID | Time (s) | Path (typed text / chip / category) | Process confirmed | Help needed | Success | Observation / quote |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | U1 | ~14 | Chip: "I need a new laptop" | P01 | No | Yes | Lena, 22, business informatics, very tech-savvy. P01 record matched on "laptop", confidence 70 % |
| 2 | U2 | ~33 | Typed (DE): "Ich brauche einen Laptop für ein neues Projekt" | P01 | No | Yes | Jonas, 24, mechanical engineering, types in German. P01 record matched on "laptop", confidence 70 % |
| 3 | U3 | ~29 | Typed: "I need a laptop for a new project" | P01 | No | Yes | Sophie, 27, working student HR, average IT skills. P01 record matched on "laptop", confidence 70 % |
| 4 | U4 | ~28 | Category: Categories → IT Hardware | P01 | No | Yes | Ahmed, 23, exchange student, prefers menus. P01 record, "Opened from category list" |
| 5 | U5 | ~49 | Typed: "equipment for new project" → category chip IT Hardware | P01 | No (fallback chips used) | Yes (close to limit) | Clara, 30, part-time MBA, low IT affinity. First "No verified match found" with category chips offered, then P01 record |

Things to observe (from the simulated pilot): uses the word "laptop" vs. a synonym (computer, PC,
Rechner, MacBook → no match), notices the category chips after a no-match, clicks the example chip,
stops on the record without confirming.

## 9 · Result calculation

`successful runs = number of rows with Success = yes` → **PASS if ≥ 4/5, otherwise FAIL.**
The prototype computes the same decision automatically after five runs; both must agree.

**Result (simulated):** 5/5 → PASS **in simulation only**. Real-user evidence for AC-02 is still missing. Main risk: synonyms ("computer", "PC", "Rechner", "MacBook") give no match, and P-E needed ~49 s via the fallback.

## 10 · How to enter the real measurements
*These steps apply to a future real session; §8 currently contains only the simulation.*

1. Copy the time, path, help flag and result of each run from the Evidence tab and your notes into §8.
2. Fill in the header fields (revision commit ID, date, moderator, note-taker) and §9.
3. Add the screenshot, commit on branch `docs/usability-validation`, open a PR, second person reviews.
4. **Never** fill a row with estimated, simulated or remembered-later values. Missing data stays empty
   and is explained in the observation column.

## 11 · Limitations

- 5 participants: a small sample; one person changes the result by 20 percentage points.
- Participants are students, not Atos employees; the process data is synthetic.
- The task card contains the word "laptop", which primes the matching keyword (see pilot finding 2).
  The wording is kept because AC-02 is defined with it.
- One device, one browser, one moderator; session conditions (room, noise) are not controlled.
- Known gap: synonyms such as "computer", "PC", "Rechner", "MacBook" return no match in v2; users
  then need the category fallback.
