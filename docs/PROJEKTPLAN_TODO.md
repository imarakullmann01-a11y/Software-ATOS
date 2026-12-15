# Old, not used anymore Atos Compass – Projektplan, Lücken-Analyse und To-do bis zur Demo

**Stand:** 09.12.2026, 12:15 (Tracker aktualisiert) · Plan erstellt 07.12.2026 (Midpoint) · **Abgabe:** 15.12.2026, 18:00 Uhr (Course Shared Folder) · **Demo:** 16.12.2026
**Team:** Imara (Versionen, Doku, Release) · Malik · Mehmet · Annika

> Quelle der Anforderungen: Folien „From vibe coding to a tested prototype“ (Semester Project, S. 1–9) und Vorlesungen 1–5.
> Abgabe laut Folien (L3 S. 22, L5 S. 15): **15.12., 18:00** (im README korrigiert).

---

## ★ Aufgaben-Tracker (Stand 09.12.2026, 12:45)

**Legende:** ✅ erledigt · 🔄 in Arbeit / PR offen · ⏳ offen · ⚠️ erledigt, aber Prozess verletzt

### Tickets ↔ GitHub

| Ticket | Inhalt | Wer | GitHub-Issue | PR | Meilenstein | Status |
|---|---|---|---|---|---|---|
| ATOS-01 | Fix Issue #1 (Matching) | Malik | #6 (geschlossen) | – (direkt auf `main`: 37b137b) | Phase 1–2 (11.12.) | ⚠️ fertig, 15/15, **ohne PR/Review** (#20) |
| ATOS-02 | Regressionsabdeckung | Malik | #7 (geschlossen) | – (direkt auf `main`: a291c7b, Regressions-Ansicht 10/10) | Phase 1–2 (11.12.) | ⚠️ fertig, **ohne PR** |
| ATOS-03 | Code-Qualität / Refactor | Malik | #10 (geschlossen) | – (direkt auf `main`: 1ba552c) | Phase 1–2 (11.12.) | ⚠️ fertig, **ohne PR** |
| ATOS-04 | Robot-Suite verifizieren | Mehmet | #15 | – | Phase 1–2 (11.12.) | 🔄 Suite läuft (v1 11/4, v2 15/15); Reproduktion auf eigenem Rechner offen |
| ATOS-05 | GitHub Actions CI | Mehmet | #16 | – | Phase 1–2 (11.12.) | 🔄 Workflow läuft (rot auf v1, grün auf v2); Review offen |
| ATOS-06 | Vorher/Nachher-Evidenz, Traceability | Mehmet | #17 | – | Phase 3 (13.12.) | ⏳ `Evidence/v2/run2` + v2-Spalte in `traceability.md` |
| ATOS-07 | Versionierung, ADR-01, Evidence Record | Imara | #3 (geschlossen) | #8 ✅ gemergt | Phase 1–2 (11.12.) | ✅ ADR-01 + Evidence Record auf `main`; ⏳ Tags fehlen |
| ATOS-08 | KI-Nutzung, Contribution Summary | Imara | #4 (wieder offen) | #9 ✅ · #24 (Malik) | Phase 3 (13.12.) | 🔄 Malik ✅ (#21, Prompts fehlen) · Mehmet #22 ⏳ · Annika ⏳ · Imara ⏳ |
| ATOS-09 | README, Release-Entscheidung, Abgabe | Imara | #5 | #11 (Draft) | Submission (15.12.) | 🔄 Entwurf „needs another check“, Demo-Kandidat 1ba552c |
| ATOS-10 | Usability AC-02 (5 Erstnutzer) | Annika | #12 | #19 (Protokoll + Pilot) | Phase 3 (13.12.) | 🔄 Protokoll fertig; 5 echte Sessions bis 12.12. offen |
| ATOS-11 | Folien (10–12, PDF) | Annika | #13 | – | Submission (15.12.) | ⏳ |
| ATOS-12 | Demo-Skript + Generalprobe | Annika | #14 | – | Final Session (16.12.) | ⏳ |

### Versionen

| Version | Commit | Tag | Tests |
|---|---|---|---|
| v1 (vorher) | `697324a` (= `Beforebug` 73a663a) | `v1-before-fix` ⏳ **fehlt** | 11 pass / 4 fail (CI 48277801734) |
| v2 (Fix, Team-Entscheidung 09.12.) | `37b137b` (Malik) | `v2-after-fix` ⏳ nach Review | 15/15 (CI 48285847333, 48286419375) |
| **Demo-Version** (Malik, #23) | `1ba552c` (Fix + Regressions-Ansicht a291c7b + Refactor) | `v2-after-fix` ⏳ nach Review #20 | 15/15 (CI 48288480065, `Evidence/v2/demo-1ba552c`) |
| verworfene Alternative | `67baeda` (Annika, Objekt/Kontext-Modell) | – | 15/15, siehe ADR-01 Option 2 |

### Nächste 5 Schritte (kritischer Pfad)

1. ⏳ **Imara:** Tag `v1-before-fix` auf `697324a` setzen (GitHub → Releases → Draft a new release → Target 697324a).
2. ⏳ **Mehmet:** Review von `697324a..1ba552c` mit Bezug auf AC-01 als Kommentar in **#20** (bis 11.12.).
3. 🔄 **Imara:** PR #8 und #9 ✅ gemergt. Nach dem Review (#20) Tag `v2-after-fix` auf **`1ba552c`** (Demo-Version). Demo-Version in `RELEASE_DECISION.md` festlegen (Kandidat: `a291c7b`).
4. ⏳ **Annika:** AC-02-Session mit 5 Erstnutzern bis 12.12. → `docs/verification/usability-AC-02.md`.
5. ⏳ **Alle:** KI-Beispiel pro Person an Imara (PR #9) bis 13.12.

> ⚠️ **Teamregel (I-4):** Am 09.12. wurde viermal direkt auf `main` gepusht (2df9d64/67baeda, 37b137b, a291c7b, 1ba552c). Malik hat in #23 zugesagt: ab jetzt nur Branch + PR + Review. Jede weitere Änderung **nur über Branch + PR**, sonst verschiebt sich die Demo-Version und die Traceability-Kette bricht.

---

## 0 · Was wird am Ende verlangt? (Checkliste aus den Folien)

| # | Anforderung (Folie) | Status heute | Wer |
|---|---|---|---|
| A1 | Team 3–4 Personen, KI-Coding-Assistent, **ein** Core-Workflow (Projekt S. 2) | ✅ Atos Compass, 4 Personen, Workflow *Describe → Interpret → Match → Review → Continue* | – |
| A2 | ≥ 2 Use Cases, 1 Core-Workflow, 2 testbare Akzeptanzkriterien (S. 4) | ✅ UC1, UC2, AC-01, AC-02 | – |
| A3 | Lauffähige erste Version (S. 4) | 🟡 `prototype/index.html` v1 = 697324a – **Tag `v1-before-fix` fehlt noch** | Imara |
| A4 | Ein Issue/Feedback, das zu einer sinnvollen Änderung führt (S. 4) | ✅ Fix in 37b137b (15/15) – ⚠️ ohne PR/Review | Malik |
| A5 | Prototyp **vorher und nachher** zeigen (S. 4) | ✅ v1 11/4 vs. v2 15/15 (`Evidence/v1`, `Evidence/v2/run1` in PR #8) | Malik + Mehmet |
| A6 | Wiederholbarer Check, verknüpft mit einem AC (S. 4) | ✅ Robot-Suite in `tests/`, läuft in CI auf jedem Push/PR | Mehmet |
| A7 | Erklären: was hat die KI generiert, ein verworfener/überarbeiteter Vorschlag, wie geprüft (S. 4) | 🔄 Gerüst in PR #9, Einträge der Mitglieder fehlen | alle → Imara sammelt |
| A8 | 1–2 Engineering-Tools anwenden, Konfiguration + Ergebnis zeigen, bei 2 Tools erklären, wie sie zusammenspielen (S. 5) | ✅ Robot Framework + GitHub Actions; Erklärung des Zusammenspiels für Folien offen | Mehmet |
| A9 | Repo-Link + **Tag/Commit-ID der Demo-Version**, Code, Tool-Konfig, Beispieldaten (S. 7) | 🟡 Commit-IDs bekannt, Tags `v1-before-fix`/`v2-after-fix` fehlen | Imara |
| A10 | README mit Setup-, Run- und Verify-Schritten, die ein anderes Team reproduzieren kann (S. 7) | 🔄 überarbeitet in PR #11 (v1/v2-Tabelle, Verify-Schritte); Reproduktion durch Teammitglied offen | Mehmet + Imara |
| A11 | Kurzer **Evidence Record**: AC → Issue → Änderung → Tool-Output (S. 7) | 🔄 PR #8 (Evidence Record + ADR-01) | Imara |
| A12 | Folien + **Contribution Summary** (inkl. ein KI-Beispiel) (S. 7) | ⏳ Folien #13 · 🔄 Contribution Summary PR #9 | Annika + Imara |
| A13 | Live-Demo 15 Min + 5 Min Q&A, **Fallback-Aufnahme** (S. 8) | ⏳ #14 | Annika |
| A14 | Usability-Check AC-02 (TC-16, 5 Erstnutzer) | ⏳ #12 – nicht mehr blockiert | Annika |

Bewertung (S. 9): 20 % Problem & Scope · **35 % Verifikation & Evidenz** · 25 % Tool-Anwendung & Reproduzierbarkeit · 20 % KI-Nutzung & Engineering-Urteil.
→ Den größten Hebel haben A4 bis A6, A8 und A11, also Fix, Vorher/Nachher, CI und Evidence Record.

---

## 1 · Was im Repo konkret fehlt oder kaputt ist (Programme und Dateien)

| # | Problem | Beleg | Folge |
|---|---|---|---|
| P1 ✅ erledigt 09.12. | **`.github/workflows/robot-tests.yml` ist leer** | Datei hat 0 Zeichen; die Actions-Runs zu `c6f0db5` und `dfef05c` sind beide *failure* | „GitHub Actions runs the same tests on every push“ im README stimmt nicht. Tool 2 liefert keine Evidenz. |
| P2 ✅ erledigt 09.12. | **Zwei verschiedene Testsuiten, keine läuft im Repo** | `Tests/` nutzt SeleniumLibrary und erwartet `${EXECDIR}/index.html`, die Datei liegt aber in `prototyp1/`. Die neue Suite (16 TCs, Playwright, `CompassBrowser.py`) steckt nur in `07.12.26/Compass_Verification_Suite.zip`. | Kein reproduzierbarer Lauf aus dem Repo heraus |
| P3 ⏳ | **Tag heißt anders als in den Dokumenten** | Es gibt nur den Tag `Beforebug` (Commit `73a663a`, enthält genau die getestete `index.html`). README, Run Instruction und Verification Suite nennen aber `v1-before-fix`. | Reviewer findet die genannte Version nicht → Tag `v1-before-fix` auf **697324a** setzen (gleiche `index.html`) |
| P4 ✅ erledigt 09.12. (37b137b) | **Fix für Issue #1 fehlt** (D-1 VPN→P03, D-2 Laptop+Home-Office→P08) | `matchRequest()` in `prototype/index.html`: Mehrwort-Keyword = 3 Punkte, Einzelwort = 2 | Kern der Bewertung („meaningful change“) fehlt |
| P5 ✅ erledigt 09.12. (37b137b) | D-3 („hours“ als Teilstring → P07) und D-4 („computer won't turn on“ → kein Treffer) offen | Verification Suite S. 3 | Optional, aber gute Regressionstests |
| P6 ✅ erledigt 09.12. | Run Instruction nur als `prototyp1/workflow.pdf` | `Tests/workflow.robot` verweist auf `docs/run-instruction.md`, die Datei gibt es nicht. Inhalt (inkl. Aufgabenkarte für 5 Nutzer) steckt in `prototyp1/workflow.pdf`. | Verweis anpassen oder PDF nach `docs/run-instruction.pdf` verschieben |
| P7 ✅ erledigt 09.12. | Platzhalter-Dateien | `Tests/decdedd`, `Evidence/ewlelwkew`, `07.12.26/results/ss`, `07.12.26/tests/dwdw`, `docs/Assignment-1/Assignment-1/read.me/hh` | wirkt unordentlich, verwirrt Reviewer |
| P8 ✅ erledigt 09.12. | Nachweise nur als ZIP | `log.html`/`report.html` und Screenshots liegen im ZIP | Reviewer kann Evidenz nicht direkt verlinken |
| P9 🔄 PR #8, #9, #11 | Keine KI-Dokumentation, kein ADR, keine Release-Entscheidung | – | 20 % „AI use & engineering judgment“ gefährdet |

**Gut zu wissen:** Die in der Verification Suite getestete `prototype/index.html` (SHA-256 `da958ba0e516…`) steckt in Commit `697324a`. **`main` enthält inzwischen v2**, deshalb gehört `v1-before-fix` auf `697324a`, nicht auf den aktuellen `main`.

**Tools:** Robot Framework (Tool 1) und GitHub Actions (Tool 2) reichen. Laut Folie S. 2 sind 1–2 Tools gefordert. SonarQube ist **nicht nötig**; wir lassen es weg und begründen das, statt halb fertig drei Tools zu zeigen.

---

## 2 · Wie jede Vorlesung im Endprodukt vorkommt

| Vorlesung | Inhalt | Wo es bei uns sichtbar wird | Status |
|---|---|---|---|
| **L1** Life-Cycle-Modelle & Scope | Need → Development → Use → Retirement; V-Modell vs. agil; **Traceability Issue → ADR → PR → Release-Tag**; CI; DevOps-Feedback; Credentials nicht ins Repo; KI im Workflow vs. im Produkt | Folie „Unser Vorgehen“: agil in Inkrementen (v1 → Feedback → v2), Teststufen nach V-Modell. Traceability-Kette Issue #1 → ADR-01 → PR → `v2-after-fix` + CI-Lauf. Kompass ist **regelbasiert** (keine KI im Produkt), die KI half nur beim Entwickeln. | ADR, PR, Tag fehlen |
| **L2** Anforderungen & Qualität | User Need → Workflow → 2 Kriterien → Evidenz; funktionales Kriterium mit klarem Ergebnis; **Qualitätsszenario** (Environment / Stimulus / Response / Measure); ISO/IEC 25010; Peer-Review eines Kriteriums | AC-01 = Functional Suitability; AC-02 = Interaction Capability als Szenario: *5 Erstnutzer, Startbildschirm → Aufgabe „neuer Laptop“ → finden & bestätigen P01 → ≥ 4/5 in ≤ 60 s ohne Hilfe*. Eine Folie zeigt das Kriterium vor/nach dem Peer-Review. | Szenario-Schreibweise in README/Folien ergänzen |
| **L3** KI-Prototyping, Versionierung, Code Review | Kleinster nützlicher Prototyp; Prompt → v1 → Review gegen Kriterium → Korrektur-Prompt → **Diff** → Commit-Message; **Driver/Reviewer** | Malik = Driver für den Fix, Mehmet = Reviewer. Diff `v1-before-fix..v2-after-fix` + Commit-Message in den Folien. Ein **verworfener KI-Vorschlag** (z. B. „mehr Keywords hinzufügen“ statt Gewichtung zu ändern) wird mit Grund gezeigt. | fehlt komplett |
| **L4** Verifikation & Tools | Test vs. Review vs. Statische Analyse; **Teststufen** (Component/System); 4 Records (Testfall, Ausführung, Defekt, Summary); **Äquivalenzklassen & Grenzwerte** (2/3 Zeichen, 8/9 von 10, 60,0/60,1 s, 3/4 von 5); Regressionstest; reproduzierbare Evidenz | Verification Suite PDF = ✅ erledigt (16 TCs, 2 Läufe, Traceability-Matrix, Defektliste). Notiz aus der Vorlesung: **„Cluster Prozesse“**. Äquivalenzklassen nach Prozess-Clustern (IT: P01/P02/P03/P08/P09 · HR: P04/P07/P10 · Finanzen: P05/P06) erklären, warum die Überschneidungen genau zwischen IT-Prozessen passieren. | ✅ Basis vorhanden, Cluster-Gedanke ergänzen |
| **L5** Delivery, Wartbarkeit, Evolution | Finding → Impact → Revision → Decision; Bugfix vs. Refactoring; **Locate / Understand / Modify / Verify**; Impact-Tabelle mit Regressionscheck; Delivery-Pipeline; **Release-Entscheidung mit expliziten Kriterien**; Rollback vs. Fix-Forward; Signal für nächste Iteration | Impact-Tabelle für den Fix (siehe §4). Release-Entscheidung „Ready for demo“ mit Kriterien. Rollback = Tag `v1-before-fix`. Notizen aus der Vorlesung: **„mit einem Skript nächste Woche kommen, nicht freestyle“** → Demo-Skript. **„Wie sind wir darauf gekommen, dass es fertig für die Demo ist, despite bug“** → Release-Begründung. **„don't break old rules“** → TC-01–TC-09 müssen nach dem Fix grün bleiben. | fehlt |

---

## 3 · Der logische Ablauf (Schritt für Schritt)

```
 1. v1 einfrieren (Tag)            → wir können später exakt „vorher“ zeigen
 2. Testsuite + CI reparieren      → Tool-Evidenz läuft automatisch je Commit
 3. CI auf v1 laufen lassen        → 11 pass / 4 fail = Beweis des Fehlers (VORHER)
 4. Fix auf Branch (KI + Review)   → Issue #1, ADR-01, Pull Request
 5. CI auf dem PR                  → 15/15 automatisch grün = NACHHER
 6. Teammate reproduziert lokal    → Reproduzierbarkeit (L5 Folie 14)
 7. Merge + Tag v2-after-fix       → Demo-Version festgelegt
 8. Usability-Session AC-02 (TC-16)→ Validierung mit echten Nutzern
 9. Evidence Record + Release-Entscheidung
10. Folien, Demo-Skript, Fallback-Video, Contribution Summary
11. Abgabe 15.12. 18:00 → Demo 16.12.
```

Warum diese Reihenfolge? Erst einfrieren (1), dann Messinstrument reparieren (2–3), **dann** ändern (4). So belegt dieselbe Suite auf zwei Tags den Unterschied, und das ist genau das, was mit 35 % bewertet wird. Wird zuerst gefixt, gibt es kein sauberes „vorher“ mehr.

---

## 4 · Der Fix (fachlich), damit alle dasselbe verstehen

**Ursache (D-1, D-2):** In `matchRequest()` bekommt ein Mehrwort-Keyword 3 Punkte, ein Einzelwort 2 Punkte. Ein Kontext-Begriff („access to“, „home office“) schlägt dadurch das eigentliche Objekt („vpn“, „laptop“). Kompass zeigt dann einen falschen Prozess mit 70 % Konfidenz und ohne Warnung.

**Kleinste sinnvolle Änderung (L3/L5):** Objekt-Keywords (laptop, vpn, password, outlook …) werden **höher** gewichtet als Kontext-Keywords (home office, access to, from home). *Optional:* Liegen zwei Prozesse knapp beieinander und haben beide Treffer, gilt die Anfrage als „ambiguous“.
D-3 („hours“ in „opening hours“): nur ganze Wörter matchen. D-4: Keywords „won't turn on“ / „not working“ zu P09 hinzufügen. **D-3 und D-4 sind optional.** Entscheidet im ADR, ob sie in v2 kommen oder bewusst offen bleiben (das ist auch Engineering-Urteil).

**Impact-Tabelle (L5 S. 5) für die Folien:**

| Bereich | Risiko durch die Änderung | Regressionscheck |
|---|---|---|
| 10 gelabelte Anfragen | Gewichtung verschiebt einen bisher richtigen Treffer | TC-07 (10/10) + TC-01, TC-09 |
| Mehrdeutigkeit | Anfrage mit 2 Themen wird nicht mehr als „ambiguous“ erkannt | TC-02 |
| Kein Treffer | Fremde Frage bekommt plötzlich einen Prozess | TC-03, TC-12 |
| Kategorie-Pfad | unberührt, muss gleich bleiben | TC-05, TC-06 |
| Issue #1 | Fehler behoben? | TC-10, TC-11 (müssen jetzt PASS sein) |

**Release-Kriterien (L5 S. 9):** Ready for demo, wenn
(a) `v2-after-fix` aus dem README startet,
(b) TC-01–TC-15 in CI **und** lokal bei einer zweiten Person grün sind,
(c) die Demo zum Tag passt.
Wenn (b) scheitert, wird `v1-before-fix` gezeigt (Rollback), mit bekannten Defekten als „Limitation“.

---

## 5 · To-do pro Mitglied

Legende: ⏰ = Deadline · 🔗 = hängt ab von · ✔ = Definition of Done

### 👩‍💼 Imara: Versionen, Evidenz, Doku & Abgabe

**Heute/morgen (07.–08.12.)**
- [ ] **I-1 Tag `v1-before-fix` setzen** auf **`697324a`** (gleiche `index.html` wie `Beforebug`). ⏰ 10.12.
  `git tag -a v1-before-fix 697324a -m "Prototype v1, Midpoint 07.12., index.html sha256 da958ba0e516" && git push origin v1-before-fix`
  ✔ Tag ist auf GitHub unter *Releases/Tags* sichtbar.
- [x] ✅ *(erledigt 09.12.)* **I-2 Repo aufräumen:** Platzhalter löschen (`Tests/decdedd`, `Evidence/ewlelwkew`, `07.12.26/results/ss`, `07.12.26/tests/dwdw`, `docs/Assignment-1/Assignment-1/read.me/hh`, `prototyp_v1` (leer, seit 09.12.)). ✔ `git ls-files` zeigt nur sinnvolle Dateien.
- [ ] ~~**I-3 Issue #1 sauber ausformulieren:**~~ *(entfällt: #1 ist geschlossen, Defekt-Beschreibung steht in ADR-01 und #6)* Titel „Confident wrong match: context keyword outweighs object keyword“, mit Expected/Observed/Steps/Severity (L4 S. 11, Defect Report), Link auf TC-10/TC-11 und auf die Screenshots. Malik zuweisen.
- [ ] ⚠️ **I-4 Team-Regeln festlegen** *(dreimal verletzt am 09.12., im Team ansprechen)*: Ab jetzt **keine Uploads direkt auf `main`** mehr. Jede Änderung kommt über Branch + Pull Request, damit CI läuft und Traceability entsteht (L1 S. 15).

**Bis 12.12.**
- [x] 🔄 *(PR #8)* **I-5 `docs/adr/ADR-01-keyword-weighting.md`** gemeinsam mit Malik: Kontext, Optionen (a) Gewichtung Objekt > Kontext, (b) Knapp-Regel → ambiguous, (c) nur mehr Keywords. Entscheidung + Begründung, Folgen, offene Punkte (D-3/D-4).
- [x] 🔄 *(PR #8)* **I-6 `docs/submission/EVIDENCE_RECORD.md`** (1 Seite, Folie S. 7 und L4 S. 26):
  AC-01 → Issue #1 → ADR-01 → PR #… → Commit/Tag `v1-before-fix` vs. `v2-after-fix` → CI-Run-Links (rot/grün) → Screenshots TC-10/TC-11 vorher/nachher → **eine Limitation** (z. B. TC-08/TC-15 manipulieren Daten im Speicher, nur Chromium getestet).
- [ ] ➡️ *(an Mehmet, ATOS-06 / #17)* **I-7 Traceability-Matrix aktualisieren** (Spalte „v2“ ergänzen) und als `docs/traceability.md` ins Repo.
- [ ] 🔄 *(PR #9, Gerüst steht)* **I-8 `docs/submission/AI_USAGE.md`** sammeln (je Mitglied 3–5 Sätze): Was hat die KI generiert (Prototyp v1, Robot-Suite, CompassBrowser.py, Fix)? **Ein Vorschlag, der überarbeitet oder verworfen wurde**, mit Grund. Wie wurde geprüft (Robot + CI + Review)?

**Bis 14.12.**
- [ ] 🔄 *(PR #11, Entwurf)* **I-9 Release-Entscheidung** schreiben (`docs/RELEASE_DECISION.md`): Kriterien aus §4, Ergebnis, Rollback-Plan, *Was bleibt offen* und Signal für die nächste Iteration (L5 S. 12). Das beantwortet auch die Notiz „Wie sind wir darauf gekommen, dass es fertig für die Demo ist, despite bug?“.
- [ ] 🔄 *(PR #11)* **I-10 README final:** Abgabedatum 15.12. korrigieren, Run-/Verify-Schritte der **einen** gültigen Suite, Demo-Tag, Links zu Evidence Record, ADR, AI_USAGE, Release-Entscheidung, Team & Rollen.

**15.12. bis 18:00**
- [ ] **I-11 Abgabe-Paket** in den Course Shared Folder: Repo-Link + Tag `v2-after-fix` + Commit-ID, Folien (PDF), Evidence Record, Contribution Summary, Fallback-Video. ✔ Ein Teammitglied hat den Ordner geöffnet und gegengecheckt.

---

### 🧑‍💻 Malik: Fix von Issue #1 (Driver)

> **Stand 09.12.:** Fix als 37b137b und Regressions-Panel als a291c7b **direkt auf `main`** gepusht (kein Branch, kein PR). CI grün, 15/15. Offen: Review durch Mehmet, KI-Dokumentation (M-3/M-4), ATOS-03 (#10).

- [ ] ⚠️ *(übersprungen, direkt auf `main`)* **M-1 Branch anlegen:** `git checkout -b fix/issue-1-keyword-weighting` (nicht auf `main` arbeiten).
- [ ] **M-2 Locate / Understand (L5 S. 4):** In `prototype/index.html` die Funktion `matchRequest()` (≈ Zeile 150) und die Keyword-Listen der 10 Prozesse lesen. In 3 Sätzen notieren, warum „access to“ (3) „vpn“ (2) schlägt.
- [ ] **M-3 KI-Prompt (L3-Stil) verwenden und speichern**, z. B.:
  > „Here is our review finding: ‚I need access to the VPN' opens P03 instead of P08 and ‚I need a new laptop for home office' opens P08 instead of P01, because multi-word context keywords score 3 and single object keywords score 2. Make the smallest code change in matchRequest() so that object keywords outweigh context keywords. The 10 labelled requests T01–T10 must still return the same IDs. Show a unified diff and suggest a commit message.“
  Prompt + Antwort in `docs/AI_USAGE.md` (Abschnitt Malik) festhalten.
- [ ] **M-4 KI-Vorschlag kritisch prüfen:** Mindestens einen Teil **überarbeiten oder verwerfen** und begründen (z. B. KI will nur Keywords ergänzen → verworfen, weil die Ursache die Gewichtung ist).
- [x] ✅ *(37b137b)* **M-5 Modify:** Kleinste Änderung umsetzen. Optional D-3 (ganze Wörter) und D-4 (P09-Keywords). Absprache mit Imara im ADR.
- [x] ✅ *(laut Commit-Message: 10/10 + 15/15)* **M-6 Lokal prüfen:** Evidence-Tab → „Run all 10 requests“ = 10/10. Manuell TC-10 bis TC-13 eintippen und Ergebnis notieren.
- [ ] ⚠️ *(Commit ja, PR nein)* **M-7 Commit + Pull Request:** Commit-Message z. B. „Weight object keywords above context keywords (fixes #1)“. PR-Beschreibung: Link Issue #1, ADR-01, betroffene ACs, „Reviewer: Mehmet“. ✔ CI läuft auf dem PR.
- [ ] **M-8 Rollentausch (L3 S. 18):** Wenn Mehmets Review eine Korrektur verlangt, wird getauscht: Mehmet ist Driver und schreibt die Korrektur, Malik ist Reviewer und prüft sie gegen AC-01.
- [ ] **M-9 Demo-Teil vorbereiten:** 4 Minuten „KI-Vorschlag & was wir geändert haben“ (Folie S. 8, Block 2).

⏰ PR offen bis **10.12.**, gemergt bis **12.12.**

---

### 🧪 Mehmet: Testsuite, CI und Code Review (Tools)

🔗 M-Aufgaben von Malik werden von Mehmet reviewt.

- [x] ✅ *(erledigt 09.12.)* **T-1 Eine einzige Suite festlegen:** Die neue Playwright-Suite (16 TCs) aus dem ZIP nach `tests/` im Repo-Root entpacken (`tests/compass.robot`, `tests/CompassBrowser.py`). Den **URL-Pfad** auf `file://${CURDIR}/../prototyp1/index.html` anpassen. Die alte Selenium-Suite `Tests/` löschen oder nach `archive/` verschieben. Begründung kommt ins README.
- [x] ✅ *(erledigt 09.12.)* **T-2 `requirements.txt`** anlegen, mit gepinnten Versionen wie im PDF: `robotframework==7.5.1`, `playwright==1.63.0`.
- [x] ✅ *(erledigt 09.12.)* **T-3 GitHub-Actions-Workflow schreiben** (`.github/workflows/robot-tests.yml`, die Datei ist aktuell **leer**):
  Trigger `push` + `pull_request`. Schritte: checkout → setup-python → `pip install -r requirements.txt` → `playwright install --with-deps chromium` → `robot --outputdir results tests/` → `actions/upload-artifact` für `results/` (immer hochladen, auch bei Fehlschlag).
  Danach ein **Commit-Status-Badge** ins README einfügen.
- [x] ✅ *(CI-Run 48277801734 auf 697324a: 11/4)* **T-4 Vorher-Lauf:** Workflow auf dem Stand `v1-before-fix` laufen lassen. ✔ Ergebnis 15 Tests, 11 pass, 4 fail (TC-10 bis TC-13), Artefakt-Link notieren. **Das ist die „Vorher“-Evidenz.**
  *Hinweis:* Rote CI auf `main` ist hier gewollt und erklärbar. Alternativ TC-10 bis TC-13 vorerst mit Tag `known-defect` markieren und in CI mit `--skiponfailure known-defect` laufen lassen (Robot 7). Das bitte im README begründen, **nicht** einfach löschen.
- [ ] ⏳ *(kein PR vorhanden → Review von `697324a..37b137b` als Kommentar auf PR #8)* **T-5 Code Review von Maliks PR:** Diff gegen ADR-01 und AC-01 prüfen. Kommentar mit Bezug auf ein Kriterium schreiben (L3-Hausaufgabe: „one review comment linked to an acceptance criterion“). ✔ CI auf dem PR = 15/15 pass.
- [ ] 🔄 *(run1 in PR #8, run2 auf eigenem Rechner offen → #17)* **T-6 Nachher-Lauf** auf `v2-after-fix`: zwei Läufe (Reproduktion), Screenshots TC-10 bis TC-13 vorher/nachher nach `Evidence/v2/`.
- [ ] **T-7 Äquivalenzklassen ergänzen** (Vorlesungsnotiz „Cluster Prozesse“): mindestens **einen neuen Testfall pro Cluster** mit zwei Themen aus dem gleichen Cluster (z. B. „password for VPN“ → P02 oder ambiguous?). Erwartung vorher im Team festlegen.
- [ ] 🔄 *(Befehle in PR #11; Tool-Zusammenspiel offen → #16)* **T-8 README-Abschnitt „Verify“:** exakt die Befehle, mit denen ein fremdes Team in 5 Minuten das Ergebnis reproduziert. Außerdem erklären, **wie die zwei Tools zusammenarbeiten**: Robot prüft das Verhalten, GitHub Actions führt Robot auf jeder Revision aus und speichert den Bericht am Commit (Folie S. 5).
- [ ] **T-9 Demo-Teil vorbereiten:** 6 Minuten „Issue → Änderung → wiederholbarer Check, Konfiguration der Tools, Ergebnis“ (Folie S. 8, Block 3).

⏰ CI läuft bis **09.12.**, Review fertig bis **11.12.**

---

### 👥 Annika: Usability-Validierung (AC-02), Folien & Demo

> **Stand 09.12.:** Alternativer Fix 2df9d64/67baeda (direkt auf `main`) – vom Team zugunsten von 37b137b verworfen, als Option 2 in ADR-01 dokumentiert.

- [ ] 🔄 *(PDF liegt jetzt unter `docs/verification/run-instruction.pdf`; Inhalt prüfen)* **A-1 Run Instruction prüfen** (existiert als `prototyp1/workflow.pdf`): nach `docs/` verschieben, Verweis in den Tests anpassen, Tag-Namen prüfen, ergänzen um: Aufgabenkarte für Testpersonen („Sie brauchen einen neuen Laptop. Finden Sie heraus, was zu tun ist.“), Startzustand (Startseite, Timer über „Start timing“ im Evidence-Tab), Regeln (keine Hilfe, max. 60 s), was als Erfolg zählt (P01 bestätigt), Datenschutz (nur Kürzel, keine Namen).
- [ ] **A-2 5 Erstnutzer organisieren** (Kommilitonen, die Kompass nie gesehen haben), Moderator = Annika, Protokoll = Imara oder Mehmet. ⏰ spätestens **12.12.**
- [ ] ⏳ *(#12)* **A-3 Session durchführen** auf `v2-after-fix`. Pro Person Zeit, Erfolg ja/nein, Beobachtung, Zitat. Ergebnis ≥ 4/5 → AC-02 **PASS**, sonst **FAIL** und Finding für die nächste Iteration.
  *Wichtig:* Die Aufgabenkarte ist eine Laptop-Anfrage. Wenn D-2 nicht behoben wäre, würde das den Test verfälschen. Das ist ein weiterer Grund, warum der Fix vorher kommt.
- [ ] **A-4 Ergebnis eintragen:** Tabelle in `docs/verification/usability-AC-02.md` + Screenshot des Evidence-Tabs. TC-16 in der Traceability-Matrix von BLOCKED auf PASS/FAIL setzen.
- [ ] ⏳ *(#13)* **A-5 Folien (≈ 10–12 Stück), Aufbau nach Folie S. 8:**
  1. Nutzer, Problem, AC-01 (2 Min, Imara)
  2. Prototyp live + KI-Vorschlag, den wir überarbeitet haben (4 Min, Malik)
  3. Issue #1 → Fix → CI rot/grün, Tool-Konfiguration (6 Min, Mehmet)
  4. Was die Evidenz belegt, was offen bleibt, AC-02-Ergebnis (3 Min, Annika)
  Dazu eine Folie „Wie die Vorlesungen im Projekt stecken“ (Tabelle aus §2).
- [ ] ⏳ *(#14)* **A-6 Demo-Skript** `docs/presentation/DEMO_SCRIPT.md` (Vorlesungsnotiz: „mit einem Skript kommen, nicht freestyle“): Wer sagt was, welche Eingabe wird getippt, welcher Tab wird geöffnet, Zeitmarken.
- [ ] **A-7 Fallback-Aufnahme** (Bildschirmvideo der kompletten Demo, ≤ 15 Min) + gespeicherte `report.html`/`log.html`, falls WLAN oder Browser streiken.
- [ ] **A-8 Generalprobe** am 15.12. mit Stoppuhr: 15 Min einhalten, 3 mögliche Q&A-Fragen vorbereiten (z. B. „Warum keine echte KI im Produkt?“, „Warum nur Chromium?“, „Was passiert, wenn sich ein Prozess ändert?“, siehe Annikas Reflexion: „last updated“-Datum).

⏰ Folien-Entwurf bis **13.12.**, Generalprobe **15.12. vormittags**

---

### 🤝 Alle gemeinsam

- [ ] 🔄 *(PR #9)* **G-1 Contribution Summary** (½ Seite): wer hat was gemacht, inkl. **ein KI-Beispiel pro Person**. Was hat die KI vorgeschlagen, was hat die Person geändert, wie wurde es geprüft? → Imara fügt zusammen. ⏰ 14.12.
- [ ] **G-2 Reproduktion durch Teammitglied (L5 S. 14 Punkt 3):** Annika führt die Verify-Schritte aus dem README auf **ihrem eigenen Rechner** aus, ohne Hilfe. Klappt das nicht, ist das README noch nicht fertig. ⏰ 13.12.
- [ ] **G-3 Kurze Session-5-Gruppen-PDF**, falls noch nicht abgegeben: beide Revisionen, Vorher/Nachher-Evidenz, Entscheidung (L5 S. 14 Punkt 4). Inhalt = Evidence Record + Release-Entscheidung.
- [ ] **G-4 Tag:** Nach Review (#20) setzt Imara `v2-after-fix` auf die Demo-Version **`1ba552c`** (es gibt keinen Merge-Commit, weil die Änderungen direkt auf `main` kamen). ⏰ 12.12.
- [ ] *(Optional, laut eurer Notiz „skip“)* individuelle Reflexion L5 S. 15 Punkt 01.

---

## 6 · Zeitplan auf einen Blick

| Datum | Meilenstein | Verantwortlich | Stand 09.12. |
|---|---|---|---|
| Mo 07.12. | Midpoint ✅, dieser Plan | Imara | ✅ |
| Di 08.12. | Tag `v1-before-fix`, Repo aufgeräumt, Issue #1 ausformuliert | Imara | 🟡 Repo ✅ · Tag ⏳ |
| Mi 09.12. | Suite im Repo + CI läuft → Vorher-Lauf 11/15 | Mehmet | ✅ |
| Do 10.12. | PR mit Fix offen, ADR-Entwurf | Malik (+ Imara) | ✅ Fix (ohne PR) · ADR in PR #8 |
| Fr 11.12. | Review durch, CI auf PR grün | Mehmet | ⏳ Review · CI ✅ |
| Sa 12.12. | Merge + Tag `v2-after-fix`, Usability-Session AC-02 | Imara / Annika | ⏳ |
| So 13.12. | Folienentwurf, Reproduktion durch Teammitglied | Annika / alle | ⏳ |
| Mo 14.12. | Evidence Record, AI_USAGE, Release-Entscheidung, Contribution Summary | Imara | 🔄 Entwürfe in PR #8, #9, #11 |
| Di 15.12. | Generalprobe, **Abgabe bis 18:00** | alle | ⏳ |
| Mi 16.12. | **Demo** (15 + 5 Min) | alle | ⏳ |

---

## 7 · Repo-Struktur (umgebaut am 09.12., so verlangt es die Abgabe-Checkliste)

```
.github/workflows/robot-tests.yml   ← Tool 2: CI, führt tests/ bei jedem Push/PR aus
requirements.txt                    ← gepinnte Tool-Versionen
prototype/index.html                ← Prototyp + synthetische Daten (P01–P10). v1/v2 über Tags, EIN Pfad (L3)
tests/compass.robot                 ← Tool 1: Robot-Suite (15 automatisierte TCs)
tests/CompassBrowser.py · tests/README.md
Evidence/v1/run1, run2              ← vorher (11/15), Screenshots je TC
Evidence/v2/run1, run2              ← nachher (run1 15/15 in PR #8, run2 offen) · alt-annika-67baeda = verworfene Alternative
docs/
  Assignment-1/                     ← Brief + Reflexionen
  verification/                     ← Lecture-4-PDF, run-instruction.pdf, traceability.md, usability-AC-02.md
  adr/ADR-01-keyword-weighting.md   ← Designentscheidung zum Fix (L1 Traceability)
  submission/                       ← EVIDENCE_RECORD, AI_USAGE, CONTRIBUTION_SUMMARY, RELEASE_DECISION
  presentation/                     ← slides.pdf, DEMO_SCRIPT.md, Link Fallback-Video
  PROJEKTPLAN_TODO.md               ← diese Datei
archive/selenium-tests-v0/          ← alte Selenium-Suite, nur zur Nachvollziehbarkeit
README.md                           ← Setup / Run / Verify / Links / Team
```

**Umbenennungen:** `prototyp1/` → `prototype/` · `prototyp1/workflow.pdf` → `docs/verification/run-instruction.pdf` · `Tests/` → `archive/selenium-tests-v0/` · ZIP `07.12.26/…` → entpackt nach `tests/` + `Evidence/v1/` · Platzhalter gelöscht.
**Pfade:** In älteren Notizen steht noch `prototyp1/`, gemeint ist `prototype/`.
