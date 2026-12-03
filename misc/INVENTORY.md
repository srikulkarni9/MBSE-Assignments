# INVENTORY.md — Provenance & Decision Log

This file documents where every adopted file came from, what was deliberately
**not** adopted (and why), which gaps exist, and which decisions were made
while restructuring this repository. It is written so that both humans and
AI agents can trace every artifact back to its origin — and so that nothing
invented ever enters the repo.

- Run / date: 2026-11-18 (initial inventory) and 2026-11-19 (consolidation
  round after the repository owner's commit `d63ce6f`; review-findings
  repair round `2ec3bda`; history-truthfulness and self-record round;
  final-review closure round — this round), session `lightning_122`, agent
  `lightning_122_worker_agent`
- Working tree: `/home/edgar/vs_code/MBSE-Assignments` (branch `main`)
- Originals outside the repo (in `~/Downloads` and in
  `~/vs_code/infotechnik/module/mbse/`) were **never modified** — only read/copied.
- Push history and the current authorisation convention are recorded in [HISTORY.md](../HISTORY.md) and [AGENTS.md](../AGENTS.md).

## 1. Files in `~/Downloads` with mtime ≥ 2026-11-18 19:15 (user's relevance cutoff)

5 files matched at inventory time (rows 1–5); one further session artifact
was observed during the session and is recorded as row 6 so the count stays
honest — see the state-update note below the table. A later owner download
is recorded as row 7 (added in the consolidation round of 2026-11-19). Each
file got an explicit decision:

| # | File (original name in `~/Downloads`) | mtime (2026-11-18) | Decision | Destination / Reason |
|---|---------------------------------------|--------------------|----------|----------------------|
| 1 | `MBSE_A4_Never_Settlers.pdf` | 19:24 | **Adopted (copy)** | → `assignments/a4_problem_understanding_and_model/MBSE_A4_Never_Settlers.pdf`. The group's own A4 submission/analysis document (reading adopted as D11, confidence medium — evidence recorded there); the lecturer's original A4 task sheet is **not** in the repo. Original stays untouched in `~/Downloads`. |
| 2 | `WhatsApp Image 2026-11-05 at 13.10.45.jpeg` | 19:25 | **Not adopted** | Screenshot of A3-PDF pages — redundant; the A3 PDF itself is in the repo (in Git history since commit `49589aa`). |
| 3 | `WhatsApp Image 2026-11-05 at 13.10.45(1).jpeg` | 19:25 | **Not adopted** | Same as #2: screenshot of A3-PDF pages, redundant. |
| 4 | `tabs_backup_2026-11-18T18-31-42-857Z.txt` | 19:31 | **Not adopted** | Browser tab-list backup with no MBSE relevance. |
| 5 | `Allgemeiner_Dateiordner.zip` | 19:42 | **Not adopted as ZIP; contents partially adopted** | The 6 course-script PDFs inside were extracted and copied to `course_material/scripts/` (see §2). The ZIP itself is NOT in the repo because it also contains `archive_filelist.csv` (see below). |
| 6 | `tabs_backup_2026-11-18T19-34-30-602Z.txt` | 20:34 | **Not adopted** (session artifact) | Second browser tab-list backup, observed during the session (mtime 2026-11-18 20:34:30); no MBSE relevance, deliberately never adopted or committed. |
| 7 | `MBSE_A3_System_model_Autonomous Driving_Never_Settlers.zip` | 23:03 | **Adopted (extracted)** | The owner's model export. Its four members — `Autonomous_Vehicle_Never_Settlers_model file`, `System_model_Autonomous Driving_Never_Settlers.png` and `.svg`, plus a copy of `MBSE_A3_Never_Settlers_SEM_Analysis.pdf` — were extracted by the owner into a legacy folder inside the repo on 2026-11-18 and are now consolidated at `assignments/a3_sem_rule_change_analysis/model/` (see §2 and §4 D12). The ZIP's copy of the SEM analysis PDF is the duplicate that was removed (§4 D13). The ZIP itself is **not** in the repo. |

**About `archive_filelist.csv` (inside the ZIP, deliberately not copied anywhere):**
a 737-byte CSV with 7 lines (header + 6 entries), columns
`Name;Size;First name;Last name;Downloads;Date;Path`. It is the download log
export of the file-sharing service the lecturer used and contains a **third
person's real name and per-file download counters**. For privacy reasons it
is not adopted into the repository in any form. The original remains inside
the untouched ZIP in `~/Downloads`. The person's name is intentionally not
reproduced in this file either.

**State update on the `~/Downloads` folder (observed 2026-11-18 ~21:05,
during patch round R1):** both browser-tab backups recorded above (row 4,
mtime 19:31, and row 6, mtime 20:34:30) are **no longer present** in
`~/Downloads` — the folder's contents changed after the inventory (directory
mtime 2026-11-18 21:00:01). They were session artifacts with no MBSE
relevance and were never adopted. The five remaining relevant files
(rows 1–3, 5 and 7) are still present unchanged (re-checked 2026-11-19).
Recorded here so the file count and the folder state stay honest (see D3).

## 2. Adopted files — provenance (source → destination, md5 for binary copies)

| Source path (outside repo, untouched) | Destination in repo | md5 |
|---------------------------------------|---------------------|-----|
| `/home/edgar/Downloads/MBSE_A4_Never_Settlers.pdf` | `assignments/a4_problem_understanding_and_model/MBSE_A4_Never_Settlers.pdf` | `2836e79b6864f93f6eaff29185a22788` |
| `/home/edgar/vs_code/infotechnik/module/mbse/NASA_MBSE_a5_Cheat_Sheet1.pdf` | `misc/NASA_MBSE_a5_Cheat_Sheet1.pdf` | `76bbbfcfe2d47566ae5ae97594fba356` |
| `/home/edgar/vs_code/infotechnik/module/mbse/NASA_MBSE_a5_human_ai.pdf` | **no longer in the repo** — the repository owner removed the copy in commit `d63ce6f` (2026-11-19); the original outside the repo is untouched | `8ff50596a8c28821abeb56ca3abfe3fa` |
| `/home/edgar/vs_code/infotechnik/module/mbse/NASA_Systems_Modeling_Handbook_Kurzfassung.pdf` | `misc/NASA_Systems_Modeling_Handbook_Kurzfassung.pdf` | `90019c0886ce1307406bcb84a73d929f` |
| `/home/edgar/Downloads/Allgemeiner_Dateiordner.zip` → entry `MBSE4B_0_Course-Intro.pdf` | `course_material/scripts/MBSE4B_0_Course-Intro.pdf` | `f5f66d6313cca8303ddd58a3411b4472` |
| `/home/edgar/Downloads/Allgemeiner_Dateiordner.zip` → entry `MBSE4B_1_Fundamentals+Methodologies.pdf` | `course_material/scripts/MBSE4B_1_Fundamentals+Methodologies.pdf` | `3a61854dc9f266b3dbccceb698cb38aa` |
| `/home/edgar/Downloads/Allgemeiner_Dateiordner.zip` → entry `MBSE4B_2_Lifecycles+Languages.pdf` | `course_material/scripts/MBSE4B_2_Lifecycles+Languages.pdf` | `a34260621150f2b177633874a0c3d7bc` |
| `/home/edgar/Downloads/Allgemeiner_Dateiordner.zip` → entry `MBSE4B_3_NGO+Requirements.pdf` | `course_material/scripts/MBSE4B_3_NGO+Requirements.pdf` | `1f8a729a6a1e18075965bdc4f263ef50` |
| `/home/edgar/Downloads/Allgemeiner_Dateiordner.zip` → entry `MBSE4B_4_Functions+MoreRequirements.pdf` | `course_material/scripts/MBSE4B_4_Functions+MoreRequirements.pdf` | `43133f9b368f39c8ee7716b3f4f2f864` |
| `/home/edgar/Downloads/Allgemeiner_Dateiordner.zip` → entry `MBSE4B_5_Architecting+Modelling.pdf` | `course_material/scripts/MBSE4B_5_Architecting+Modelling.pdf` | `75aaa0aa5437087be5a0460ddc846ad0` |
| `/home/edgar/Downloads/MBSE_A3_System_model_Autonomous Driving_Never_Settlers.zip` → entry `Autonomous_Vehicle_Never_Settlers_model file` | `assignments/a3_sem_rule_change_analysis/model/MBSE_A3_Never_Settlers_model.sysml` | `c5a827abc6f2ac37e6f8b1c6d9eb37e5` |
| `/home/edgar/Downloads/MBSE_A3_System_model_Autonomous Driving_Never_Settlers.zip` → entry `System_model_Autonomous Driving_Never_Settlers.png` | `assignments/a3_sem_rule_change_analysis/model/MBSE_A3_Never_Settlers_model.png` | `38dc8fd67ad7c2c8c64a0ae5262305f1` |
| `/home/edgar/Downloads/MBSE_A3_System_model_Autonomous Driving_Never_Settlers.zip` → entry `System_model_Autonomous Driving_Never_Settlers.svg` | `assignments/a3_sem_rule_change_analysis/model/MBSE_A3_Never_Settlers_model.svg` | `1de41bf0407552bc2d5bb79917deacaa` |
| owner download, rendered via Firefox (PDF metadata: Creator `Mozilla Firefox 156.0`, creation date 2026-11-18 22:58:38 CET) and placed by the owner directly into the repo; the downloaded source file was **not identifiable** in `~/Downloads` on 2026-11-19 | `course_material/shell_eco/Shell Eco-marathon 2027 Official Rules, Chapter I - shell-eco-marathon-2027-official-rules-chapter-one.pdf` | `269ad7ea68d2b7d39381a83af040e7dd` |
| Rule PDF supplied by the user in the repository on 2026-11-29 | `course_material/shell_eco/SEM Poland Chapter II Rules 2026 - shell-eco-marathon-poland-2026-chapter-two-rules.pdf` | `f0aaa6e04954a8bf197f04655a9a6f87` |
| Rule PDF supplied by the user in the repository on 2026-11-29 | `course_material/shell_eco/Shell Eco-Marathon 2025 Championship Series Rules, Chapter 3 - shell-eco-marathon-2025-championship-series-rules-chapter-iii.pdf` | `4799b0d4d45c7524b79dde77bbc70820` |
| Rule PDF supplied by the user in the repository on 2026-11-29 | `course_material/shell_eco/Shell Eco-marathon 2027 Official Rules, Chapter IV_ Autonomous Driving Competition - shell-eco-marathon-twenty-twentyseven-autonomous-competition-rules-chapter-iv-final-tagged.pdf` | `caaa0c29ba9490313bac0863d04e6636` |

**A6 revision artifacts (2026-11-29):**

- `assignments/a6_version2/assignment.md` — assignment revision and source register based on the A6 brief, the original A6 artifacts and the supplied rule editions.
- `assignments/a6_version2/MBSE_A6_Never_Settlers_v2.pdf` — report based on the revised assignment and SysML requirements.
- `assignments/a6_version2/model/MBSE_A6_Never_Settlers_v2.sysml` — derived from the original A6 SysML export. Applicability is recorded in the revision contract.

**A7 review artifacts (2026-12-03):**

- [Review contract](../assignments/a7_stakeholder_review/assignment.md) records the maintainer's scope and rule sources.
- [Review SysML](../assignments/a7_stakeholder_review/model/MBSE_A7_Never_Settlers.sysml) derives from A6 v2 and adds selected review views, a rule-change trace, a compute decision and evidence plans.
- [Live Cues](../assignments/a7_stakeholder_review/MBSE_A7_Live_Cues.pdf) and [Presenter Playbook](../assignments/a7_stakeholder_review/MBSE_A7_Presenter_Playbook.pdf) were exported from one storybook. The playbook includes the editable source as a PDF attachment.

**Moved (not copied) inside the repo:**

- `MBSE_A3_Never_Settlers_SEM_Analysis.pdf` — moved with `git mv` from the repo
  root to `assignments/a3_sem_rule_change_analysis/`. Git blob SHA
  `3fcf0f319e8b18c191de36a9deade190de74baa1` unchanged (md5
  `6d57e24cc5135352335bd2621fe45cbb`), file history traceable back to commit
  `49589aa` via `git log --follow`.
- A3 model assets — moved with `git mv` on 2026-11-19 from the legacy folder
  `assignments/MBSE_A3_System_model_Autonomous Driving_Never_Settlers/` to
  `assignments/a3_sem_rule_change_analysis/model/`: the textual SysML v2
  export as `MBSE_A3_Never_Settlers_model.sysml` (Git blob SHA
  `ffcb5f6cba788e4a3c43ffcef43f2502222878a5`) and the renderings as
  `MBSE_A3_Never_Settlers_model.png` (blob SHA
  `ce1e818bdff811952d55c877718323e9bdedbef0`) and
  `MBSE_A3_Never_Settlers_model.svg` (blob SHA
  `fe3ee1ad39f604ff97f304a94b0170d809feb930`). All three blob SHAs are
  unchanged — the files are byte-identical to their state in commit
  `d63ce6f`; only the path and the file names changed.

## 3. Documented gaps (honest state — nothing invented, nothing backfilled)

Current A6 open items are recorded in
[the Poland 2027 A6 contract](../assignments/a6_version2/assignment.md#open).
A7 rehearsal and review evidence are tracked in
[the A7 contract](../assignments/a7_stakeholder_review/assignment.md#open).

1. **The A4 SysML model file is still missing — other model files exist.**
   The SysML model referenced in `MBSE_A4_Never_Settlers.pdf`
   (`MBSE_A4_Never_Settlers_model.sysml`, Part A) was never exported — it
   presumably existed only inside kotar.app. Therefore
   `assignments/a4_problem_understanding_and_model/model/` contains only the
   placeholder `model/README.md` — the model file itself is missing; export
   instructions: `model/README.md`. *(The earlier wording of this gap — "no
   `.sysml`, `.sysmlx`, `.xmi` or `.kerml` file exists anywhere on this
   machine" — was true on 2026-11-18 and is stale since: the repo now holds
   the A3 model export and the A6 model.)*
2. **A6 event instructions and verification.** The agreed Poland Chapter II
   settings are in `SR-ADC-110`. The briefing time, any continuation limit or
   equipment request, and physical verification are tracked under
   [A6 open items](../assignments/a6_version2/assignment.md#open).
3. **The A3 PDF is AI-generated as a whole — not only its "2027 Rules"
   column.** The PDF itself carries the disclaimer *"AI generated content
   using Gemini AI"*, printed directly next to the prompt line
   ("Comparison of rule/regulation changes between 2025 Vs 2026 Vs 2027");
   the disclaimer therefore covers the entire document, the 2025/2026
   contents included. Treat the whole A3 document as an **unverified
   draft**, not as authoritative rule text.
4. **The A3 model export is a raw tool export.** It defines the vehicle and
   its six logical parts (perception, autonomous control, vehicle motion,
   safety, electrical energy, vehicle platform) but carries no requirements,
   no allocations and no functional flows. The requirement baseline and the
   functional analysis live in the A6 model
   (`assignments/a6_version2/model/MBSE_A6_Never_Settlers_v2.sysml`).

## 4. Documented decisions

- **D1 — Documentation language: English.** The group's artifacts (A3/A4
  PDFs) and the course material are in English; the repo is public and
  agent-facing. Switching the language later is pure text work.
- **D2 — Only assignments with actual artifacts get assignment subfolders.**
  Those are the group assignments with artifacts on this machine: A3, A4 and
  A6 (A6 added by the repository owner in commit `d63ce6f`). A1/A2/A5 have
  no artifacts on this machine; no folders are invented for them — they are
  recorded as gaps in README/HISTORY instead (see README/HISTORY gaps).
- **D3 — No false statements: gaps are documented, not invented.** Wherever
  evidence is missing, the documentation records the gap with its
  confidence level instead of filling it with plausible-sounding content
  (missing model file, missing original task sheets, A1/A2/A5 with no
  artifacts, dates that cannot be proven). The same applies to file counts
  and folder state: the `~/Downloads` contents changed during the session
  (the tab backups were gone by ~21:00) and this is recorded as a state
  update in §1 rather than silently keeping a stale count.
- **D4 — NASA cheat sheet adopted as a copy.** The original at
  `/home/edgar/vs_code/infotechnik/module/mbse/NASA_MBSE_a5_Cheat_Sheet1.pdf`
  stays untouched.
- **D5 — `git mv` for the A3 PDF (history preservation), copies for
  everything from `~/Downloads`.** Renaming via Git keeps the file history
  traceable; downloads are copied so the originals stay untouched.
- **D6 — Privacy exclusions.** Three classes of material are deliberately
  kept out of the repository in any form: `archive_filelist.csv` (a third
  person's real name plus per-file download counters, §1), the two
  WhatsApp JPEGs (screenshots of the A3 PDF — redundant because the PDF
  itself is in Git history since `49589aa`, and the private chat context
  is not ours to publish), and the browser-tab backups (private session
  artifacts, §1 rows 4 and 6).
- **D7 — `*.sysml` is NOT ignored in `.gitignore`.** Assignment A4 explicitly
  requires keeping model files in Git for history and diffs.
- **D8 — The November 19 pushes were performed by the repository owner.** The
  repository owner pushed commit `d63ce6f` ("initial folder structure &
  assignment 6", 2026-11-19 00:52 CET) themselves and later also pushed the
  session's consolidation commit `cd95afa` themselves (2026-11-19 02:32:42
  CET; evidence: raw remote reflog + the owner's note `temp.txt`).
  `origin/main` is therefore an ancestor of the local `HEAD`; the November 19 session delegated its pushes to the owner. The current push convention is in [AGENTS.md](../AGENTS.md).
- **D9 — Commit author convention.** The 2026-11-18 session commits
  (`c464124`, `92e94b5`, `d4614d0`, `bed4efd`, `4739c9d`, `3ac349c`,
  `b2dd5aa`) used the author and committer identity
  `lightning_122_worker_agent <166285592+EdiDorner@users.noreply.github.com>`
  (template_session_agent convention), so the Git history shows who
  executed what; the repository owner's own commits keep their original
  identity (see `49589aa`). From the consolidation commit `cd95afa` onward
  the session deliberately uses the distinct identity
  `lightning_122_worker_agent <lightning_122_worker_agent@localhost>`, so
  that agent commits are clearly distinguishable from the owner's commits
  in `git log`.
- **D10 — Rights notice.** The rights situation of the adopted course
  material is addressed in the `## Rights notice` section of `README.md`
  (added in commit `bed4efd`): the material is kept for the internal use
  of team never settlers, and the repository owner confirms the
  distribution rights before any push to the public remote. No legal
  advice is given.
- **D11 — Reading of the A4 PDF: the group's own submission, not the task
  sheet.** The A4 PDF is documented as the group's own A4
  submission/analysis document (confidence: medium). Evidence: the PDF is
  structured as an analysis product — "3. Key steps we took",
  "4. Where we are uncertain", "Model mapping (Session 3)" — and contains
  no task list, no deadlines and no grading criteria; the author field is
  "Un-named" (`pdfinfo`). The lecturer's original A4 task sheet is not in
  the repo and its location is unknown. Cross-referenced in
  `assignments/a4_problem_understanding_and_model/assignment.md` (Open)
  and in the README status table.
- **D12 — The A3 model assets live in
  `assignments/a3_sem_rule_change_analysis/model/`.** The owner's model
  export (textual SysML v2) and its PNG/SVG renderings were moved with
  `git mv` from the legacy folder
  `assignments/MBSE_A3_System_model_Autonomous Driving_Never_Settlers/`
  — whose name contained spaces — to the canonical A3 path
  `assignments/a3_sem_rule_change_analysis/model/`, renamed to
  `MBSE_A3_Never_Settlers_model.sysml`, `…_model.png` and `…_model.svg`.
  All three files are byte-identical to their state in commit `d63ce6f`
  (Git blob SHAs unchanged); nothing was edited. Reason: one folder per
  group assignment, model files under `model/`, no spaces in folder names
  (AGENTS.md naming rule) — and the A3 model belongs next to the A3
  analysis it belongs to.
- **D13 — Obsolete and redundant material removed on the owner's explicit
  order of 2026-11-19.** Two files were deleted:
  (a) the internal A6 discussion draft `MBSE_A6_Never_Settlers.pdf`
  (231 646 bytes, md5 `893756bea95d7534d90f97a020f950d8`) from the legacy
  folder — named by the owner as obsolete material. It was a colleague's
  worked-out solution, reviewed as an input for A6 and cited as source [8]
  in the A6 report; it remains retrievable in Git history at commit
  `d63ce6f`.
  (b) the byte-identical duplicate of `MBSE_A3_Never_Settlers_SEM_Analysis.pdf`
  (md5 `6d57e24cc5135352335bd2621fe45cbb`, verified identical to the
  canonical copy in `assignments/a3_sem_rule_change_analysis/`) from the
  legacy folder. The canonical copy is untouched and its history stays
  traceable to commit `49589aa`.
  The A6 deliverables themselves (`assignments/a6_system_model_v2/MBSE_A6_Never_Settlers.pdf`
  and `model/MBSE_A6_Never_Settlers.sysml`) were **not** touched — they
  remain byte-identical to commit `d63ce6f`.
- **D14 — Rule editions applicable to A6 (2026-11-29).** The project team and
  professor agreed to use the four latest available editions until
  officially superseded. 2027 Chapters I and IV govern the vehicle and ADC
  rules. Poland 2026 Chapter II supplies the Poland ADC settings, and 2025
  Chapter III applies within the Championship Series for qualified Urban
  Concept teams (Arts. 300–305).
  [A6 sources and scope](../assignments/a6_version2/assignment.md#sources)
