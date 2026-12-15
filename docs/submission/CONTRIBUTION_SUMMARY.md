# Contribution summary

Status: 15.12.2026. Only real contributions are listed. Details on AI use: [AI_USAGE.md](AI_USAGE.md).

| Member | Role | Main contributions | AI example (suggestion → our change → how verified) |
| --- | --- | --- | --- |
| Imara | Versioning, documentation, release | Project plan & task split; repo restructure + CI workflow (PR #2); issues #3 – #5; ADR-01 / evidence record (ATOS-07); AI usage (ATOS-08); release decision (ATOS-09); tags `v1-before-fix` / `v2-after-fix` | AI's first matrix (content × language) for Lecture 4 → rejected, team kept Annika's matrix, AI only used for review (2 corrections accepted) → checked against `matchRequest()` and CI run 48277801734 |
| Malik | Driver (fix issue #1) | Fix for issue #1 (37b137b), regression view (a291c7b), refactor (1ba552c) = demo version; ATOS-01 – 03 (#6, #7, #10) | Copilot proposed event delegation + extra input-type checks → not implemented, unnecessary scope → local 10/10, Robot 15/15, CI run 48288480065 green |
| Mehmet | Tests, CI, review | Independent reproduction on his own Windows machine (`Evidence/v2/run2`, 15/15 on `1ba552c`); review #20 of the demo diff (found the plural limitation); assigned ATOS-04 – 06 | GitHub Copilot for ATOS-04 – 06 prompts; code changes not merged to `main`; see AI_USAGE.md (Mehmet, from #22) |
| Annika | Usability (AC-02), slides, demo | Alternative fix `strong`/`ctx` + regression panel (2df9d64, 67baeda, ADR-01 option 2); matrix for Lecture 4; review of AC-02 protocol (PR #19); final slides; AC-02 session: see `usability-AC-02.md` | see AI_USAGE.md (Annika) |
