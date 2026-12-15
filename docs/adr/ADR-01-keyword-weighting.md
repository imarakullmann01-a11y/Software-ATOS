# ADR-01 · Keyword weighting in matchRequest()

- **Status:** accepted by the team on 09.12.2026 — v2 = commit `37b137b` (Malik) · **review pending**
- **Linked:** Issue #1 · AC-01 · TC-10 – TC-13 (D-1 – D-4) · tracking issue #3 (ATOS-07)
- **Missing link:** both candidate fixes were committed directly to `main`, not through a pull request.
  There is therefore no PR number and no recorded review for this decision yet.

## Context
In v1 (`v1-before-fix`, commit 697324a / tag `Beforebug` 73a663a) every keyword scored by its
length: a multi-word keyword 3 points, a single word 2 points. Matching used substring search.
Consequences observed in the Robot suite ([CI run 48277801734](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48277801734), 11 passed / 4 failed):

| Defect | Test | Input (short) | v1 behaviour |
| --- | --- | --- | --- |
| D-1 | TC-10 | VPN access request | context keyword "access to" wins → wrong process, confident, no warning |
| D-2 | TC-11 | laptop + home office | wrong process (P08) instead of P01 |
| D-3 | TC-12 | out-of-scope question containing "hours" | false hit on P07 |
| D-4 | TC-13 | incident without a listed keyword | no match |

The core problem: the **context** of a request ("access to", "home office") outweighed its
**object** ("vpn", "laptop"), and Compass showed a confident wrong answer.

## Options
1. **Minimal reweighting (commit `37b137b`, Malik):** keep the v1 scoring; the three generic
   context keywords "access to", "home office", "hours" score only 1 point; keywords match only on
   token boundaries; power-on failure phrases added to P09.
2. **Full object/context model (commits `2df9d64`, `67baeda`, Annika):** every keyword list split
   into `strong` (3 points) and `ctx` (1 point); a match needs an object keyword; ambiguity only
   between processes that both have object keywords; out-of-scope list; regression panel "1b".
3. Only add more keywords.

## Decision
**Option 1** is v2.

- It fixes D-1 – D-4: 15/15 passed (local run `Evidence/v2/run1`, CI runs
  [48285847333](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48285847333) and [48286419375](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48286419375)).
- It is the smallest change to the matching logic (one set and one scoring line), so its effect
  is easy to review, explain in the demo and roll back.
- It was made by the ticket owner of the fix (ATOS-01).

**Rejected:**
- Option 2 also passes 15/15 ([CI run 48279905904](https://github.com/imarakullmann01-a11y/Software-ATOS/actions/runs/48279905904), `Evidence/v2/alt-annika-67baeda`)
  and is the more general model, but it re-classifies every keyword of all ten processes and
  changes the decision rules. That is a larger change with more risk of unintended behaviour,
  and it is not needed to meet AC-01. Kept as a candidate for the next iteration.
- Option 3 alone: more keywords do not change the weighting, so D-1/D-2 would remain.

## Consequences
- Regression: TC-01 – TC-09, TC-14, TC-15 still pass.
- Side effect found in review #20 (Mehmet, 09.12.2026): whole-word matching also stops plural forms from matching ("laptops", "applications", "trainings" → no match; v1 matched them). The suite has no plural case, so it stayed green. **Decision (Imara, 09.12.2026): accepted as a known limitation for the demo, no further change to `prototype/`**; fix candidate for the next iteration: also match keyword + "s"/"es" (checked locally: all 15 tests and three plural probes pass with it).
- Risk: only three context keywords are down-weighted. A new generic phrase (e.g. "from home")
  can cause the same defect again → each new keyword must be checked against `CONTEXT_KEYWORDS`.
- 37b137b also removed the out-of-scope text, the "further concerns" hint, the in-page regression panel "1b" and the embedded logo that 67baeda had added (confirmed by Malik in #21); a new regression view followed in a291c7b;
  the logo path `assets/atos-logo-white.png` did not exist (same as in v1); fixed in #26. The out-of-scope text and "further concerns" hint were never in v1 – nothing was removed relative to v1.
- Demo version: `1ba552c` (regression view a291c7b + refactor 1ba552c on top of the fix, same matching results; confirmed by Malik in #23).
- Done: the diff `697324a..1ba552c` was reviewed by Mehmet (#20); tag `v2-after-fix` is set on `1ba552c`.
- Done: AI use for the fix (GitHub Copilot, Malik) and for the alternative is recorded in `AI_USAGE.md` (ATOS-08).
