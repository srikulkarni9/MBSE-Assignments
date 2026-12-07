# Assignment 7 — Stakeholder review, Version 2

The professor and the proTRon team will see how model-based systems
engineering (MBSE) helps a project assess rule changes, coordinate subsystem
interfaces and plan its evidence. The example is Team Never Settlers'
Battery Electric Prototype for the Shell Eco-marathon Poland 2027 Autonomous
Driving Competition (ADC). The talk closes by inviting proTRon to trace one
requirement through to a measured result. *(high — A7 Version 2 brief)*

## Required

- Explain the vehicle boundary, requirements, verification plan, subsystem
  interactions, nominal and safety functions, and onboard compute trade-off.
  Use the sector stop to connect a rule change to behaviour and a planned
  vehicle test. *(high — A7 Version 2 brief and A6 v2 model)*
- Deliver six focused SysML views and a spoken close in about 10:30.
  Provide a one-page English cue sheet and a playbook with the same seven
  cues, detailed directions and an editable common source. *(high — A7
  Version 2 brief)*

## Delivered

- [Review model](model/MBSE_A7_Never_Settlers.sysml) based on A6 v2.
  Start in `NeverSettlersA7::ModelViews::reviewStart`. The table gives
  the live order and intended Kotar diagram types. *(high — checked model
  definitions and Storybook)*
- [Live Cues](MBSE_A7_Live_Cues.pdf) is a one-page run sheet.
  [Presenter Playbook](MBSE_A7_Presenter_Playbook.pdf) gives timing,
  what to show, presenter directions and the spoken close across four pages.
  Its editable UTF-8 attachment `MBSE_A7_Storybook.txt` is the shared source
  for both exports. *(high — PDF contents and export checks)*

### Presentation route

| No. | Station | Live view | Intended Kotar type | Time |
|---|---|---|---|---:|
| 01 | Goal and Scope | `reviewStart` | Structure Tree | 1:00 |
| 02 | Requirements Overview | `requirementsOverview` | Structure Tree | 1:45 |
| 03 | Verification Overview | `verificationOverview` | Structure Tree | 1:00 |
| 04 | Vehicle Subsystems | `subsystemOverview` | Structure Tree | 1:30 |
| 05 | Vehicle Functions and Sector Stop | `functionsOverview` | Actions | 2:45 |
| 06 | Onboard Architecture Alternatives | `icsOptions` | Structure Tree | 1:15 |
| 07 | Why MBSE for proTRon? | Spoken close | | 1:15 |
| | **Total** | | | **10:30** |

- The five Structure Tree entries use `GeneralView` with
  `Views::asTreeDiagram`. The Actions entry uses `ActionFlowView`.
  *(high — SysML definitions)*
- Supplementary views retain the interface and allocation detail
  (`blackBox`, `whiteBox`), attempt and individual action flows
  (`attemptOverview`, `driveCourseFlow`, `disengageAutonomyFlow`,
  `emergencyIsolationFlow`), rule records and comparison
  (`ruleSources`, `requirementsBaseline`, `eventInputs`, `stopRuleTrace`),
  and decision and evidence detail (`icsReferenceDecision`,
  `evidenceDetails`, `evidenceAndFeedback`). *(high — SysML definitions)*
- `functionsOverview` ties the F1 stop sequence to **★ 2027 SR-ADC-103**
  and `checkSectorStopPosition`. Chapter IV Art. 407(e)(ii) specifies zero
  speed with the vehicle front at most 3.5 m short of the line and the entire
  vehicle on the approach side. The planned track test records front gap,
  zero speed, whole-vehicle position and restart timing. *(high — Chapter IV
  comparison and model trace)*
- `icsOptions` connects the integration reference to the capacity check in
  `reviewOnboardControl`. It checks all processing deadlines under
  representative sensor load and reopens the distributed option if a
  deadline is missed. *(high — decision record and verification plan)*

### Requirements coverage

Each row names a group in `requirementsOverview`. Its aliases resolve
to original requirement elements with their IDs, text, sources, allocations
and planned verification methods. A6 v2, A7 v1 and A7 v2 have identical
ID sets by package, with 22 requirements in `VehicleBaseline` and four in
`ProcessBaseline`. *(high — baseline and resolved-model comparison)*

| Group | Count | Original IDs |
|---|---:|---|
| Autonomous operation | 6 | `SR-ADC-101`, `SR-ADC-102`, `SR-ADC-103`, `SR-ADC-104`, `SR-ADC-105`, `SR-ADC-110` |
| Safety | 11 | `SR-ADC-106`, `SR-ADC-107`, `SR-ADC-108`, `SR-ADC-109`, `SR-SAF-003`, `SR-SAF-004`, `SR-SAF-005`, `SR-SAF-019`, `SR-SAF-101`, `SR-SAF-102`, `SR-SAF-103` |
| Vehicle and electrical | 5 | `SR-ADC-111`, `SR-SAF-104`, `SR-P-005`, `SR-P-101`, `SR-P-102` |
| Team and project | 4 | `SR-PRJ-003`, `SR-PRJ-101`, `SR-DOC-003`, `SR-DOC-101` |

- Apply the 2027 Chapter I and IV rules. Treat the development-efficiency
  check under `SR-ADC-111` as a team requirement and the Poland course
  settings under `SR-ADC-110` as provisional inputs based on Poland 2026
  Chapter II. *(high — model sources, medium — use of event inputs for 2027)*

### Checks performed

- [Spec42 0.64.0](https://github.com/elan8/spec42/releases/tag/v0.64.0)
  reported zero errors, warnings or informational diagnostics. Its diagram
  export resolved the six station views in route order. The requirements
  projection contained four top-level groups and all 26 aliases, and the
  semantic export resolved each alias to its original requirement. The
  Actions projection included F1–F3, F1's nested steps and the stop trace
  elements. *(high — executed validator and export checks)*
- Compared A7 v2 with A7 v1 and A6 v2. Both baseline packages match
  A7 v1 byte for byte. All 47 allocation statements and the existing
  dependency and explicit verification statements match A7 v1.
  The Chapter IV source and stop trace, controlled authority-loss check
  and onboard mounting/capacity link were also checked through the
  review of the affected elements. *(high — model comparison)*
- Text extraction confirmed the seven titles and cues and six live view
  names in the same order in both PDFs and the embedded Storybook. The
  attachment was extracted and checked against the export source. All five
  PDF pages were rendered and visually inspected. *(high — executed PDF checks)*
- Ran `bash misc/verify_repo.sh`. The pre-existing lecture-list discrepancy
  is recorded in [Run 11](../../misc/VERIFICATION.md#run-11--a7-stakeholder-review-version-2-2026-12-07).
  *(high — executed repository check)*

## Open

- **Kotar rehearsal.** The browser access host was unavailable for this
  run. In Kotar 1.2, open the diagram type menu, choose **Show a view
  usage…**, then select `NeverSettlersA7::ModelViews::reviewStart` and click
  **Show**. Use the same menu to load the remaining views in route order
  and check the diagram type in the table for each view. Confirm readability
  at presentation size, each requirements group's expansion and alias
  navigation, and the F1 zoom and stop evidence while keeping Actions open.
  Check the two compute alternatives side by side and deliver the spoken
  close without switching views. Time the complete route. If **Show a view
  usage…** is unavailable, check the installed version and use the model
  outline and diagram filters to locate the exposed elements. *(high —
  observed access failure and Kotar 1.2 release notes, deployment behaviour
  pending rehearsal)*
- **Event inputs.** Reconfirm `SR-ADC-110` against the official Poland 2027
  event instructions when available, including briefing, any continuation
  limit, camera and telemetry. *(medium — provisional Poland 2026 basis
  and A6 open items)*
- **Evidence and decisions.** Collect physical track, safety, inspection
  and compute capacity evidence. Confirm computing headroom before
  settling the production design. Capture stakeholder feedback against
  stable model IDs. *(high — model plans and decision status)*

## Sources


- A7 stakeholder-review brief and maintainer scope update, 2026-12-03,
  and Version 2 presentation brief, 2026-12-07 (task instructions). *(high)*
- [A6 v2 baseline and sources](../a6_version2/assignment.md) and
  [A6 v2 SysML](../a6_version2/model/MBSE_A6_Never_Settlers_v2.sysml). *(high)*
- [2026 Chapter IV, v1.1, Art. 407(e)(ii), p. 6](https://www.shellecomarathon.com/about/global-rules/_jcr_content/root/main/section/simple/simple_473604194/call_to_action/links/item1.stream/1765283615532/4da2e9db501eb02e980d4e382558cbf3c1ffdca8/shell-eco-marathon-2026-autonomous-competition-rules-chapter-four.pdf#page=6)
  and [2027 Chapter IV, Art. 407(e)(ii), p. 5](../../course_material/shell_eco/Shell%20Eco-marathon%202027%20Official%20Rules%2C%20Chapter%20IV_%20Autonomous%20Driving%20Competition%20-%20shell-eco-marathon-twenty-twentyseven-autonomous-competition-rules-chapter-iv-final-tagged.pdf#page=6).
  *(high — official edition comparison)*
- [2027 Chapter I](../../course_material/shell_eco/Shell%20Eco-marathon%202027%20Official%20Rules%2C%20Chapter%20I%20-%20shell-eco-marathon-2027-official-rules-chapter-one.pdf),
  [Poland 2026 Chapter II](../../course_material/shell_eco/SEM%20Poland%20Chapter%20II%20Rules%202026%20-%20shell-eco-marathon-poland-2026-chapter-two-rules.pdf),
  [2025 Chapter III](../../course_material/shell_eco/Shell%20Eco-Marathon%202025%20Championship%20Series%20Rules%2C%20Chapter%203%20-%20shell-eco-marathon-2025-championship-series-rules-chapter-iii.pdf)
  and the [organiser’s Poland event page](https://www.shellecomarathon.com/programme/poland-2027-mileage-challenge.html).
  *(high for edition contents, medium for Poland 2027 planning inputs)*
- [Kotar Getting Started](https://github.com/planetaryutilities/kotar-support/wiki/Getting-Started#9-view-the-model-graphically)
  and [Kotar 1.2 graphical editor release notes](https://github.com/planetaryutilities/kotar-support/wiki/What's-new-in-Kotar-1.2#2-graphical-editor-overhaul).
  *(high — vendor documentation)*
