# Traceability matrix (AC → method → test case → verdict per revision → evidence)

## Revisions under test

| Label | Commit | `prototype/index.html` sha256 | Note |
| --- | --- | --- | --- |
| **v1** (before fix) | `697324a` | `da958ba0e516…80490370` | same hash as in `Evidence/README.md`; source of `Evidence/v1/run1` + `run2` |
| **v2** (after fix) | `37b137b` | `9d3e4e69472e…ed36b1ab8ac` | fix for issue #1 (ADR-01): context keywords weigh 1, whole-word match only, P09 + "won't turn on" |
| v2 demo | `1ba552c` | `8650cb78b350…818a80d8d` | refactored matcher, see `Evidence/v2/demo-1ba552c` |

> ⚠️ **Tag `v1-before-fix` does not point to v1.** It points to `e1f5c80`, whose prototype is
> byte-identical to `1ba552c` (after the fix) and passes 15/15. Tag `Beforebug` (`73a663a`) has no
> prototype. To reproduce v1, use commit **`697324a`**, not the tag. Retagging is tracked separately.

The test suite (`tests/`) is identical in `697324a`, `37b137b` and `1ba552c`. Only the prototype changed.

## Summary per acceptance criterion

| Criterion | Method | Level | Cases | v1 (`697324a`) | v2 (`37b137b`) | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| AC-01 | Dynamic testing (automated) | System + component | TC-01 – TC-09 | PASS 9/9 | PASS 9/9 | `Evidence/v1/run1`, `run2` · `Evidence/v2/run1` |
| AC-01 (risk) | Dynamic testing (automated) | System | TC-10 – TC-13 | **FAIL 4/4** (D-1 – D-4) | **PASS 4/4** | `…/screens/TC-10 … TC-13` in v1 and v2 runs |
| AC-02 (rule) | Dynamic testing (automated) | System + component | TC-14 – TC-15 | PASS 2/2 | PASS 2/2 | as above |
| AC-02 (users) | Manual usability session | System | TC-16 | **NOT RUN** | **NOT RUN** | `docs/verification/usability-AC-02.md` |

Totals of the automated suite: **v1 15 tests, 11 passed, 4 failed** (run1 and run2) ·
**v2 15 tests, 15 passed, 0 failed** (run1). v2 run2: **not run yet** (see below).

## Part A – Automated evidence (Robot Framework, TC-01 – TC-15)

| Test | AC | Input | Expected | Actual v1 (run1 / run2) | Actual v2 run1 | v2 run2 | Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |
| TC-01 | AC-01 | "I need a new laptop" | P01 record, confidence 70 %, prerequisites, steps, destination; *Confirm* opens Atos Hardware Shop (mock) | PASS / PASS | PASS | not run | `screens/TC-01_…png` |
| TC-02 | AC-01 | "I need to claim my travel costs" | ambiguous: "Expenses / Business Travel", no record, 10 category chips | PASS / PASS | PASS | not run | `screens/TC-02_…png` |
| TC-03 | AC-01 | "help" | no match, "never invents instructions", no record, 10 chips | PASS / PASS | PASS | not run | `screens/TC-03_…png` |
| TC-04 | AC-01 | "" · "ab" · "abc" | "Please enter a request first." twice, then "No verified match found" | PASS / PASS | PASS | not run | `screens/TC-04_…png` |
| TC-05 | AC-01 | category P06 | P06 record, "Opened from category list", no confidence | PASS / PASS | PASS | not run | `screens/TC-05_…png` |
| TC-06 | AC-01 | "I need a new laptop" → *Not what I meant* | record closed, 10 chips, step "1 DESCRIBE" active | PASS / PASS | PASS | not run | `screens/TC-06_…png` |
| TC-07 | AC-01 | 10 labelled requests | 10/10 correct IDs, Decision PASS, no FAIL cells | PASS / PASS | PASS | not run | `screens/TC-07_…png` |
| TC-08 | AC-01 | 1 then 2 expected IDs set to P99 (in memory) | 9/10 → PASS · 8/10 → FAIL | PASS / PASS | PASS | not run | `screens/TC-08_…png` |
| TC-09 | AC-01 | "Passwort gesperrt" | P02 | PASS / PASS | PASS | not run | `screens/TC-09_…png` |
| **TC-10** (D-1) | AC-01 | "I need access to the VPN" | **P08** | **FAIL – opened P03** / same | **PASS – P08** | not run | v1 + v2 `screens/TC-10_Risk_VPN_access_request_issue_1.png` |
| **TC-11** (D-2) | AC-01 | "I need a new laptop for home office" | **P01** | **FAIL – opened P08** / same | **PASS – P01** | not run | `screens/TC-11_Risk_two_topics_laptop_for_home_office.png` |
| **TC-12** (D-3) | AC-01 | "What are the canteen opening hours?" | **No verified match found** | **FAIL – P07 record shown** ("hours") / same | **PASS – no match** | not run | `screens/TC-12_Risk_out-of-scope_question_must_not_match.png` |
| **TC-13** (D-4) | AC-01 | "my computer won't turn on" | **P09** | **FAIL – no record shown** / same | **PASS – P09** | not run | `screens/TC-13_Risk_clear_incident_without_a_listed_keyword.png` |
| TC-14 | AC-02 | timed run, "I need a laptop for a new project" → *Confirm* | "Selected P01 (correct)", 1/1, "4 to go" | PASS / PASS | PASS | not run | `screens/TC-14_…png` |
| TC-15 | AC-02 | injected runs 59.9 / 60.0 / 60.1 s, helped, wrong | 2/5 FAIL · 4/5 PASS · 3/5 FAIL | PASS / PASS | PASS | not run | `screens/TC-15_…png` |

Sources of the "actual" values: `Evidence/v1/run1/output.xml`, `Evidence/v1/run2/output.xml`
(generated 07.12.2026) and `Evidence/v2/run1/output.xml` (generated 09.12.2026). Failure messages
for v1 are quoted from the Robot log, e.g. `"I need access to the VPN" opened P03, expected P08`.
TC-08 and TC-15 inject data in memory; they verify the decision rules, not real user sessions.

**v2 run2 (independent second run)** – status: **not run**. To be run by a second team member on
their own machine (see `tests/README.md`); results go to `Evidence/v2/run2/` and replace
"not run" in the column above. Nothing in this column may be filled in without that run.

## Part B – Manual evidence (TC-16, AC-02 with five first-time users)

| Test | AC | Input | Expected | Actual v1 | Actual v2 | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| TC-16 | AC-02 | task card "You need a laptop for a new project…", 5 first-time users | ≥ 4/5 confirm P01 within 60.0 s without help | **NOT RUN** | **NOT RUN** | protocol: `docs/verification/usability-AC-02.md` |

TC-16 is **not part of the automated suite** and has **not been carried out**. TC-14 and TC-15 only
check that the timing and the decision rule work. `usability-AC-02-simulated-pilot.md` is a
simulation with fictional personas and estimated times – it is **not evidence** for TC-16 or AC-02.
AC-02 stays **OPEN** until the real session has taken place and its results are recorded here.
