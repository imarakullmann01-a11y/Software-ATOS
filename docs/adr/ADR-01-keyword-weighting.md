# ADR-01 · Keyword weighting in matchRequest()

- **Status:** implemented on `main` (commits 2df9d64, 67baeda, 09.12.2026) — **review pending**
- **Linked:** Issue #1 · AC-01 · TC-10 – TC-13 (D-1 – D-4) · tracking issue #3 (ATOS-07)
- **Missing link:** the change was committed directly to `main`, not through a pull request.
  There is therefore no PR number and no recorded review for this decision yet.

## Context
In v1 (`v1-before-fix`, commit 697324a / tag `Beforebug` 73a663a) every keyword scored by its
length: a multi-word keyword 3 points, a single word 2 points. Matching used substring search.
Consequences observed in the Robot suite (CI run 48277801734, 11 passed / 4 failed):

| Defect | Test | Input (short) | v1 behaviour |
| --- | --- | --- | --- |
| D-1 | TC-10 | VPN problem from home office | context keyword wins → wrong process, ~70 % confidence, no warning |
| D-2 | TC-11 | laptop + home office | wrong process (P08) instead of P01 |
| D-3 | TC-12 | substring "hours" inside other words | false hit on P07 |
| D-4 | TC-13 | incident wording | missing keywords → no match |

The core problem: the **context** of a request ("access to", "home office") outweighed its
**object** ("vpn", "laptop"), and Compass showed a confident wrong answer.

## Options
1. Object keywords score higher than context keywords.
2. Close scores between processes that both have object hits → treat as ambiguous.
3. Only add more keywords.

## Decision
Options 1 and 2 combined; option 3 only as a supplement (D-4).

- Each process keyword list is split into `strong` (object, `W_STRONG = 3`) and `ctx`
  (context, `W_CTX = 1`).
- **Rule 1:** a match needs at least one object keyword, otherwise `nomatch`
  (with an out-of-scope hint where applicable).
- **Rule 2:** `ambiguous` only if the runner-up also has an object keyword and the score gap is < 2.
- **Rule 3:** other processes with their own object keyword are shown as further concerns.
- Keywords are matched as whole words (`kwRe()`, optional plural/past suffix) instead of substrings (D-3).
- Missing incident keywords were added (D-4).
- Confidence formula changed from `0.5 + 0.1·top − 0.05·second` to `0.4 + 0.1·top − 0.05·second`.

**Rejected:** option 3 alone. More keywords do not change the weighting, so a context word
could still outweigh the object (D-1/D-2 would remain).

## Consequences
- Verification: local run and CI runs 48279239283 (2df9d64) and 48279905904 (67baeda): 15/15 passed.
- Regression: TC-01 – TC-09 still pass; the in-page regression panel "1b" re-runs the risk cases.
- Risk: the split into `strong`/`ctx` is a manual judgement per keyword; new keywords must be
  classified, otherwise a request without any object keyword becomes `nomatch`.
- Open: the decision was not reviewed before merge — a second team member must review the diff
  `697324a..67baeda` and confirm or revise this ADR before tag `v2-after-fix` is set.
- Open: who proposed the rule set and whether AI generated it is not recorded here (see ATOS-08, `AI_USAGE.md`).
