# Assignment 7 — Stakeholder review

First System Requirements Review (SRR) for Team Never Settlers and its
Battery Electric Prototype for the Shell Eco-marathon Poland 2027 Autonomous
Driving Competition (ADC). *(high — A7 brief and A6 v2 configuration)*

## Required

- Explain the vehicle boundary, the attempt and safety interventions, the
  requirement sources, the architecture trade-off and the evidence plan
  from an A6-derived SysML v2 model. Elicit corrections and agree the next
  evidence priority. *(high — A7 brief)*
- Provide an English live cue sheet and a playbook with identical numbered
  cues and detailed presenter directions. The maintainer assigned the live
  Kotar rehearsal to themselves and scoped the presentation files to the
  two moderation PDFs. *(high — maintainer instruction, 2026-12-03)*

## Delivered

- [Review model](model/MBSE_A7_Never_Settlers.sysml) starts at
  `ModelViews::reviewStart`. `requirementsBaseline` reaches all 26 inherited
  system and process requirements. The named F1–F3 views cover nominal
  driving, driver intervention and emergency isolation. A6 v2 remains the
  source baseline. *(high — model comparison)*
- `stopRuleTrace` links the **★ 2027** clarification of IV 407(e)(ii) to
  `SR-ADC-103`, `driveCourse` and the planned `checkSectorStopPosition`
  track test. The 2027 wording specifies the approach side, front distance
  and whole-vehicle crossing criterion. `eventInputs` records the provisional
  status of `SR-ADC-110`. *(high — official Chapters II and IV, review model)*
- `icsReferenceDecision` gives the central integration reference, the
  distributed alternative and their evidence needs. `evidenceAndFeedback`
  opens the discussion of planned checks and team feedback. *(high — review model)*
- [Live Cues](MBSE_A7_Live_Cues.pdf) is a one-page run sheet.
  [Presenter Playbook](MBSE_A7_Presenter_Playbook.pdf) gives the owner role,
  opening question, model path, focus, handoff and return path for each
  station. Its editable `MBSE_A7_Storybook.txt` attachment is the common
  source for both PDFs. *(high — PDF contents and export checks)*
- **Checks performed.** Spec42 0.64.0 reported zero errors and warnings on
  A7. The baseline comparison matched all inherited IDs, requirement content
  and verification methods, allocations, and functional trace targets.
  PDF text extraction matched all 13 cues in wording and order. All seven PDF
  pages rendered and were visually inspected. See the
  [repository verifier run](../../misc/VERIFICATION.md#run-10--a7-stakeholder-review-2026-12-03)
  for the pre-existing lecture-list discrepancy. *(high — executed checks)*

## Open

- **Kotar.** The maintainer will rehearse the start at `reviewStart`, the
  main view and zoom transitions, and return paths. That rehearsal covers
  actual rendering, diagram types, documentation access and legibility at
  presentation size. *(high — maintainer instruction)*
- **Event inputs.** Reconfirm `SR-ADC-110` against the official Poland 2027
  event instructions when available, including briefing, any continuation
  limit, camera and telemetry. *(medium — provisional Poland 2026 basis
  and A6 open items)*
- **Evidence and decisions.** Collect physical track, safety, and inspection
  evidence. Confirm the computing headroom of the integration reference
  before settling the production design. Capture stakeholder feedback
  against stable model IDs. *(high — model plans and decision status)*

## Sources

- A7 stakeholder-review brief and maintainer scope update, 2026-12-03
  (task instructions). *(high)*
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
