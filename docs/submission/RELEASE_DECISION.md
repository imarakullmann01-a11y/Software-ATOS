# Release decision for the demo (16.12.2026)

**Candidate:** v2 – commit **`1ba552c`** (fix 37b137b + regression view a291c7b + refactor; confirmed by Malik in #23) · tag `v2-after-fix` not yet set
**Status of this decision:** draft, 09.12.2026 — to be finalised after the open checks below.

| Criterion | Evidence | Met? |
| --- | --- | --- |
| Core scenario passes (TC-01 – TC-09, TC-07 10/10) | CI [48288480065](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48288480065) on 1ba552c · `Evidence/v2/demo-1ba552c` (15/15) · `Evidence/v2/run1` | ✅ yes |
| Issue #1 fixed (TC-10, TC-11) and D-3, D-4 (TC-12, TC-13) | same runs: 15/15 passed; v1 run [48277801734](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48277801734): 11/4 | ✅ yes |
| Regression: no previously passing test fails | TC-01 – TC-09, TC-14, TC-15 pass on v1 and v2 | ✅ yes |
| Change reviewed by a second person | v2 commits (37b137b, a291c7b, 1ba552c) went directly to `main`, no PR / review yet (#20) | ❌ open |
| Tagged version runs from the README instructions | reproduction by a second team member on own machine (`Evidence/v2/run2`) | ❌ open |
| AC-02: ≥ 4/5 first-time users confirm P01 within 60 s | `docs/verification/usability-AC-02.md` (empty) | ❌ open |
| Rollback target exists | tag `v1-before-fix` on 697324a not yet created | ❌ open |
| Team knows what to show | `docs/presentation/DEMO_SCRIPT.md` (empty) | ❌ open |

**Decision (current):** **needs another check.** The automated evidence supports v2, but review,
reproduction, AC-02 and the tags are missing. v2 must not be called release-ready until these rows are ✅.

**Rule for the final decision:** demo v2 if all rows are ✅. If AC-02 fails, demo v2 anyway and
present the usability result as a finding (the fix concerns AC-01). If a regression appears in v2
that cannot be fixed before 15.12., roll back.

**Fallback (rollback):** `v1-before-fix` (697324a) — runs, but D-1 – D-4 are known defects and
would be shown as limitations.

**Still open / signal for the next iteration:**
- Only three context keywords down-weighted → re-check new generic phrases; the full object/context model (67baeda, ADR-01 option 2) is a candidate
- Plural forms are not recognised since the whole-word fix 37b137b: "I need new laptops", "I need access to applications" and "book trainings" return no match (v1 matched them). Found in review #20, accepted for the demo (no further change to `prototype/`), fix candidate for the next iteration: also match keyword + "s"/"es".
- The "further concerns" hint existed only in the rejected alternative 67baeda, never in v1; logo path fixed in #26
- Synonyms (computer, PC, Rechner, MacBook) are not recognised (see AC-02 pilot)
- Only Chromium tested
- Process change: fixes go through a PR with review (v2 bypassed this)
