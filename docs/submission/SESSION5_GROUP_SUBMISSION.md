# Session 5 – Group work: Make one change and decide

**Course:** Werkzeuge und Methoden der Softwareentwicklung (DHBW Mannheim) · **Project:** Atos Compass  
**Team:** Imara Kullmann, Malik Logan, Mehmet Altun, Annika Krüger · **Date:** 09.12.2026  
**Repository:** imarakullmann01-a11y/Software-ATOS · **Tasks:** slide 14, steps 01–04 (individual reflection not included)

## 01 – Finding and original version

**Finding (issue #1, defects D-1 – D-4):** the keyword matcher ranks a generic context word higher
than the actual object of the request. Example: "I need access to the VPN" opens the
*software access* process (P03) instead of *VPN* (P08).

| | |
| --- | --- |
| Original version | v1 = commit `697324a` (rollback tag `v1-before-fix` planned) |
| Criterion | AC-01: the correct process record is shown for labelled requests; no instructions for out-of-scope questions |
| Evidence | CI run [48277801734](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48277801734): **11 passed / 4 failed** · `Evidence/v1/run1` |

Recorded behaviour of v1:

| Test | Input | Expected | v1 `697324a` |
| --- | --- | --- | --- |
| TC-10 | "I need access to the VPN" | P08 VPN | ❌ P03, 70 %, hit "access to" |
| TC-11 | "I need a new laptop for home office" | P01 Laptop | ❌ P08, 70 %, hit "home office" |
| TC-12 | "What are the canteen opening hours?" | no match | ❌ P07, 70 %, hit "hours" |
| TC-13 | "my computer won't turn on" | P09 Incident | ❌ no match |

TC-01 – TC-09, TC-14 and TC-15 passed on v1 (incl. TC-07: 10/10 labelled requests).

## 02 – One focused change and rerun

**Impact analysis (Locate → Understand → Modify → Verify).** The change is located in
`matchRequest()` and the keyword lists in `prototype/index.html`. Affected areas:

| Area | Risk | Regression check |
| --- | --- | --- |
| Normal matching of the 10 labelled requests | correct matches lose score | TC-07 (10/10), TC-01, TC-09 |
| Ambiguous requests | ask-back no longer triggered | TC-02 |
| Out-of-scope / no match | invented instructions | TC-03, TC-12 |
| Category path & correction flow | UI flow broken | TC-05, TC-06 |
| Issue #1 itself | fix incomplete | TC-10, TC-11, TC-13 |

**Revision:** commit `37b137b` (Malik) – **3 lines added, 2 removed** in `prototype/index.html`:

1. context keywords "access to", "home office", "hours" score 1 instead of 2–3;
2. keywords only match as whole words (no substring hits);
3. "won't turn on" / "wont turn on" added to P09 Incident.

```
+const CONTEXT_KEYWORDS=new Set(["access to","home office","hours"]);
-  if(t.includes(" "+n+" ")||(n.length>=5&&t.includes(n))){score+=n.includes(" ")?3:2;...}
+  if(t.includes(" "+n+" ")){score+=CONTEXT_KEYWORDS.has(n)?1:n.includes(" ")?3:2;...}
```

The demo version `1ba552c` contains this fix plus the regression view (`a291c7b`) and a refactor,
with identical matching results. A broader alternative (Annika, `67baeda`, object/context model)
was rejected in ADR-01 as too large for one focused change.

**Rerun (after):**

| Test | v1 `697324a` | demo `1ba552c` |
| --- | --- | --- |
| TC-10 VPN | ❌ P03 | ✅ P08, 65 %, "vpn" |
| TC-11 Laptop for home office | ❌ P08 | ✅ P01, 65 %, "laptop" |
| TC-12 Canteen hours | ❌ P07 | ✅ no match |
| TC-13 Computer won't turn on | ❌ no match | ✅ P09, 80 %, "won't turn on" |
| Criterion AC-01 (TC-07) | ✅ 10/10 | ✅ 10/10 |
| Regression TC-01 – TC-15 | 11/15 | **15/15** |

CI runs: [48285847333](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48285847333),
[48286419375](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48286419375) (37b137b) and
[48288480065](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48288480065) (1ba552c), all green.
Evidence: `Evidence/v2/run1`, `Evidence/v2/demo-1ba552c` (log, report, screenshots per test).

## 03 – Teammate reproduction and demo decision

| Who | What | Result |
| --- | --- | --- |
| Annika | local Robot run on `39e8d41` (same prototype as 1ba552c) and manual check of the demo inputs on v1, v2 and main (issues #13/#14) | 15/15, inputs behave as above |
| Malik | local Robot run (issue #21) | 15/15 |
| Mehmet | independent run + review of 697324a..1ba552c (issues #17, #20) | **pending** |

**Release criteria (slide 9) for the demo version `1ba552c`:**

| Criterion | Status |
| --- | --- |
| Main scenario passes | ✅ 15/15 in CI and locally (2 teammates) |
| Version runs from the instructions | ✅ README quick start; reproduced by Annika and Malik |
| Version is tagged | ❌ `v2-after-fix` not yet set (after review #20) |
| Team knows what to show | ⚠️ demo script drafted (Annika), not yet merged |
| AC-02 usability (≥ 4/5 users in 60 s) | ❌ session not yet run; protocol ready |

**Decision: needs another check (conditional go).** The change fixes issue #1 without regressions
and is ready to demo *for AC-01*. It becomes "ready" once Mehmet's review (#20) is done and the
tag `v2-after-fix` is set on `1ba552c`. If a regression appears that cannot be fixed before
15.12., we **roll back** to `697324a` (static HTML, no data migration → rollback is safe) and show
D-1 – D-4 as known limitations. Small findings after the review are handled **fix-forward**.

**Signal for the next iteration:** synonyms (computer, PC, Rechner, MacBook) are not recognised;
only three context words are down-weighted; the AC-02 session will show whether users find P01
within 60 s. Process: v2 commits went directly to `main` – future fixes go through a PR with review.

## 04 – Submission

This document (Markdown + PDF) is the group submission. Before/after evidence: `Evidence/v1/run1`
and `Evidence/v2/demo-1ba552c`; decision record: `docs/adr/ADR-01-keyword-weighting.md`,
`docs/submission/RELEASE_DECISION.md`, `docs/submission/EVIDENCE_RECORD.md`.
