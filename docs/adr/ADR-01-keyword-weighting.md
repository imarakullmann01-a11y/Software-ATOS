# ADR-01 · Keyword weighting in matchRequest()

- **Status:** proposed / accepted (date)
- **Linked:** Issue #1 · AC-01 · TC-10, TC-11 (D-1, D-2) · PR #…

## Context
Multi-word keywords score 3 points, single words 2. A context keyword ("access to", "home office")
outweighs the object of the request ("vpn", "laptop"). Compass then shows a wrong process with 70 %
confidence and no warning.

## Options
1. Object keywords score higher than context keywords.
2. Close scores with hits in several processes → treat as ambiguous.
3. Only add more keywords.

## Decision
…

## Consequences
- Regression checks: TC-01 – TC-09, TC-07 (10/10), TC-12
- Open on purpose (if not fixed): D-3 (substring "hours"), D-4 (missing incident keywords)
