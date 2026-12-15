# Traceability matrix (AC → method → test case → verdict per revision → evidence)

## Revisions under test

| Label | Commit | `prototype/index.html` sha256 | Note |
| --- | --- | --- | --- |
| **v1** (before fix) | `697324a` = tag `v1-before-fix` | `da958ba0e516…80490370` | source of `Evidence/v1/run1` + `run2` |
| **v2** (after fix) | `37b137b` | `9d3e4e69472e…1ab8ac` | fix for issue #1 (ADR-01): context keywords weigh 1, whole-word match only, P09 + "won't turn on" |
| v2 demo candidate | `1ba552c` | `8650cb78b350…18a80d8d` | fix + regression view + refactor; source of `Evidence/v2/demo-1ba552c` and `Evidence/v2/run2` |
| current `main` | `b03e01f` (prototype) | `13e7c19a6383…16f5b74795` | + logo path (#26) + UI refactor (#27); matching logic unchanged; CI [48320954946](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48320954946): 15/15 |

The test suite (`tests/`) is the same for all revisions. Only the prototype changed.
Tag `v2-after-fix` is set on the final demo commit after the review in #20.

**Setup for every automated run:** `pip install -r requirements.txt`, `python -m playwright install chromium`,
`robot --outputdir <folder> tests/` (details: [`tests/README.md`](../../tests/README.md)). Test data is the
synthetic process list inside `prototype/index.html` (P01 – P10) plus the inputs in the table below.

## Summary per acceptance criterion

| Criterion | Method | Level | Why the method fits | Cases | v1 `697324a` | v2 `37b137b` / `1ba552c` | Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |
| AC-01 | Dynamic testing (automated, Robot Framework) | System + component | AC-01 is a pass/fail rule on observable output (correct process ID and fields) and must be re-checked on every change | TC-01 – TC-09 | PASS 9/9 | PASS 9/9 | `Evidence/v1/run1`, `run2` · `Evidence/v2/run1`, `run2`, `demo-1ba552c` |
| AC-01 (risk) | Dynamic testing (automated) | System | regression cases for the found defects D-1 – D-4 (issue #1) | TC-10 – TC-13 | **FAIL 4/4** | **PASS 4/4** | screenshots, see Part A |
| AC-02 (rule) | Dynamic testing (automated) | System + component | checks that timing and the 4-of-5 / 60 s decision rule are computed correctly | TC-14 – TC-15 | PASS 2/2 | PASS 2/2 | as above |
| AC-02 (users) | Manual usability session | System | "first-time users find P01 in 60 s" can only be measured with real people | TC-16 | not run | **SIMULATED 5/5** (no real users) | [`usability-AC-02.md`](./usability-AC-02.md) |

Totals of the automated suite: **v1 15 tests, 11 passed, 4 failed** (run1 and run2) ·
**v2 15 tests, 15 passed, 0 failed** (run1, run2, demo-1ba552c).

## Part A – Automated evidence (Robot Framework, TC-01 – TC-15)

| Run | Revision | Who / where | Result | Folder |
| --- | --- | --- | --- | --- |
| v1 run1 | `697324a` | 07.12.2026 | 11 passed, 4 failed | [`Evidence/v1/run1`](../../Evidence/v1/run1/report.html) |
| v1 run2 | `697324a` | 07.12.2026 | 11 passed, 4 failed | [`Evidence/v1/run2`](../../Evidence/v1/run2/report.html) |
| v2 run1 | `37b137b` | 09.12.2026, Linux container | 15 passed | [`Evidence/v2/run1`](../../Evidence/v2/run1/report.html) |
| v2 run2 | `1ba552c` (prototype sha256 `8650cb78…`) | 09.12.2026, Mehmet, own Windows machine, Python 3.13.7, Robot 7.5.1, Playwright 1.63.0 | 15 passed | [`Evidence/v2/run2`](../../Evidence/v2/run2/report.html) |
| demo | `1ba552c` | 09.12.2026, Linux container | 15 passed | [`Evidence/v2/demo-1ba552c`](../../Evidence/v2/demo-1ba552c/report.html) |

| Test | AC | Input | Expected | v1 run1 / run2 | v2 run1 | v2 run2 | Evidence |
| --- | --- | --- | --- | --- | --- | --- | --- |
| TC-01 | AC-01 | "I need a new laptop" | P01 record, confidence 70 %, prerequisites, steps, destination; *Confirm* opens Atos Hardware Shop (mock) | PASS / PASS | PASS | PASS | `screens/TC-01_…png` |
| TC-02 | AC-01 | "I need to claim my travel costs" | ambiguous: "Expenses / Business Travel", no record, 10 category chips | PASS / PASS | PASS | PASS | `screens/TC-02_…png` |
| TC-03 | AC-01 | "help" | no match, "never invents instructions", no record, 10 chips | PASS / PASS | PASS | PASS | `screens/TC-03_…png` |
| TC-04 | AC-01 | "" · "ab" · "abc" | "Please enter a request first." twice, then "No verified match found" | PASS / PASS | PASS | PASS | `screens/TC-04_…png` |
| TC-05 | AC-01 | category P06 | P06 record, "Opened from category list", no confidence | PASS / PASS | PASS | PASS | `screens/TC-05_…png` |
| TC-06 | AC-01 | "I need a new laptop" → *Not what I meant* | record closed, 10 chips, step "1 DESCRIBE" active | PASS / PASS | PASS | PASS | `screens/TC-06_…png` |
| TC-07 | AC-01 | 10 labelled requests | 10/10 correct IDs, Decision PASS, no FAIL cells | PASS / PASS | PASS | PASS | `screens/TC-07_…png` |
| TC-08 | AC-01 | 1 then 2 expected IDs set to P99 (in memory) | 9/10 → PASS · 8/10 → FAIL | PASS / PASS | PASS | PASS | `screens/TC-08_…png` |
| TC-09 | AC-01 | "Passwort gesperrt" | P02 | PASS / PASS | PASS | PASS | `screens/TC-09_…png` |
| **TC-10** (D-1) | AC-01 | "I need access to the VPN" | **P08** | **FAIL – opened P03** / same | **PASS – P08** | **PASS** | [v1](../../Evidence/v1/run1/screens/TC-10_Risk_VPN_access_request_issue_1.png) · [v2 run1](../../Evidence/v2/run1/screens/TC-10_Risk_VPN_access_request_issue_1.png) · [v2 run2](../../Evidence/v2/run2/screens/TC-10_Risk_VPN_access_request_issue_1.png) |
| **TC-11** (D-2) | AC-01 | "I need a new laptop for home office" | **P01** | **FAIL – opened P08** / same | **PASS – P01** | **PASS** | [v1](../../Evidence/v1/run1/screens/TC-11_Risk_two_topics_laptop_for_home_office.png) · [v2 run1](../../Evidence/v2/run1/screens/TC-11_Risk_two_topics_laptop_for_home_office.png) · [v2 run2](../../Evidence/v2/run2/screens/TC-11_Risk_two_topics_laptop_for_home_office.png) |
| **TC-12** (D-3) | AC-01 | "What are the canteen opening hours?" | **No verified match found** | **FAIL – P07 record shown** ("hours") / same | **PASS – no match** | **PASS** | [v1](../../Evidence/v1/run1/screens/TC-12_Risk_out-of-scope_question_must_not_match.png) · [v2 run1](../../Evidence/v2/run1/screens/TC-12_Risk_out-of-scope_question_must_not_match.png) · [v2 run2](../../Evidence/v2/run2/screens/TC-12_Risk_out-of-scope_question_must_not_match.png) |
| **TC-13** (D-4) | AC-01 | "my computer won't turn on" | **P09** | **FAIL – no record shown** / same | **PASS – P09** | **PASS** | [v1](../../Evidence/v1/run1/screens/TC-13_Risk_clear_incident_without_a_listed_keyword.png) · [v2 run1](../../Evidence/v2/run1/screens/TC-13_Risk_clear_incident_without_a_listed_keyword.png) · [v2 run2](../../Evidence/v2/run2/screens/TC-13_Risk_clear_incident_without_a_listed_keyword.png) |
| TC-14 | AC-02 | timed run, "I need a laptop for a new project" → *Confirm* | "Selected P01 (correct)", 1/1, "4 to go" | PASS / PASS | PASS | PASS | `screens/TC-14_…png` |
| TC-15 | AC-02 | injected runs 59.9 / 60.0 / 60.1 s, helped, wrong | 2/5 FAIL · 4/5 PASS · 3/5 FAIL | PASS / PASS | PASS | PASS | `screens/TC-15_…png` |

`screens/` means the `screens/` folder of each run listed above. Sources of the "actual" values:
`output.xml` of each run. Failure messages for v1 are quoted from the Robot log, e.g.
`"I need access to the VPN" opened P03, expected P08`. TC-08 and TC-15 inject data in memory;
they verify the decision rules, not real user sessions.

## Part B – Manual evidence (TC-16, AC-02 with five first-time users)

| Test | AC | Input | Expected | Actual v1 | Actual v2 | Evidence |
| --- | --- | --- | --- | --- | --- | --- |
| TC-16 | AC-02 | task card "You need a laptop for a new project…", 5 first-time users | ≥ 4/5 confirm P01 within 60.0 s without help | not run | **SIMULATED 5/5** (estimated times) | protocol: [`usability-AC-02.md`](./usability-AC-02.md) |

TC-16 is **not part of the automated suite**. A session with real first-time users was **not carried
out**. On 15.12.2026 AC-02 was evaluated with five fictional personas (see `usability-AC-02.md` §8):
their inputs were entered into the real prototype, the app responses are real, the **times are
estimates**. Result: 5/5 in simulation. This is **not real-user evidence**; AC-02 is therefore reported
as *passed in simulation only*. TC-14 and TC-15 only check that the timing and the decision rule work.

## Known limitation (accepted)

| Probe | v1 `697324a` | current `main` | Status |
| --- | --- | --- | --- |
| "I need new laptops" | P01 | no match | known limitation |
| "I need access to applications" | P03 | no match | known limitation |
| "book trainings" | P10 | no match | known limitation |

Found in review #20 (whole-word matching from 37b137b). Accepted for the demo without a further
change to `prototype/`; not part of the automated suite. Probed in the browser on 09.12.2026.

## Open

- TC-16 / AC-02: a session with five real first-time users (only simulated so far)
- Plural / synonym limitation (see above): fix candidate for the next iteration
