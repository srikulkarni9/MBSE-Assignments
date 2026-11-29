# Assignment 6 — Shell Eco-marathon Poland 2027 ADC

The vehicle is a **Prototype** in the **Battery Electric** class for the
**Autonomous Driving Competition** at Shell Eco-marathon Poland 2027.
The architecture covers the vehicle in its ADC configuration. The Safety
Driver is physically on board and remains outside the vehicle system boundary
as a human actor.

## Required

- Review the A3/A4 artifacts with the A5 cheat sheet and sort requirements by
  applicability before establishing a system baseline. *(high — Session 5,
  slide 52 and Session 4, slide 62)*
- Describe the black-box boundary and its exchanges, then model the internals
  with at least two functional flows. Compare architecture and function
  realisation options. *(high — Session 5, slides 26, 40, 46–47 and 52)*
- Share the updated model as SysML or Capella and provide an assignment
  document. *(high — Session 5, slide 52)*

## Delivered

- [Version 2 assignment report (PDF)](MBSE_A6_Never_Settlers_v2.pdf) covers
  the baseline, three functional flows and architecture comparison.
  *(high — revised assignment and SysML model)*
- [SysML v2 model](model/MBSE_A6_Never_Settlers_v2.sysml) with 26 system requirements in the vehicle
  baseline, process requirements, stakeholder trace, subsystem allocations
  and a planned verification method for each system requirement. The six
  logical subsystems come from A3. The goals and objectives retain the link to
  A4, including the explicitly labelled initial team targets.
  *(high — A3 model, A4 analysis and revised SysML)*
- **Rules baseline.** The project team and professor agreed to use the four
  latest available rule chapters until an official edition supersedes them.
  The source register records each edition and scope. Chapter I governs Prototype packaging, running gear,
  brakes and driver ballast, along with the Battery Electric drivetrain and
  protection. Chapter IV governs track behaviour, the onboard Internal
  Computer System (ICS), driver intervention, state reporting and scoring.
  The ADC exceptions relevant to the model cover sensors and related
  equipment at the vehicle envelope, the optional purpose-built motor
  controller and ADC-specific hand devices. Each regulatory requirement
  cites its chapter and article. *(high — Chapters I and IV)*
- **Poland ADC settings (SR-ADC-110).** Chapter II sets a 1.30 km course,
  an 8 min efficiency time limit and three sectors with intermediate stops
  and an obstacle-avoidance section. The finish line ends the final sector
  under IV 406d. The event permits up to one scored attempt per session.
  Unused attempts do not carry over when a team misses a session. The best
  result counts. Practice attempts are unlimited during practice sessions,
  with a reasonable effort to finish within the competition time limit.
  The Safety Driver may stop manually after the rear crosses the finish,
  and the team retrieves the vehicle immediately. The team obtains track
  coordinates through the Data and Telemetry Portal and the briefing time
  through the official event schedule. *(high — II 207, 237–242 and
  IV 405d, 406, 407 and 409)*
- **Championship scope.** Chapter III 300–305 limits the Championship Series
  to qualified Urban Concept teams. Its race and energy allocation rules
  and its organiser computer, telemetry and shutdown relay (III 320–322,
  327–328) apply within that series. The Prototype ADC vehicle uses the
  onboard ICS and status contact under IV 411–412, with Chapter I emergency
  isolation. *(high — Chapters I, III and IV)*
- **Black box.** The driver exchanges commands, hand-device states and
  emergency requests with the vehicle. Officials supply the start signal
  and have access to the external shutdown. The vehicle reports Autonomous
  State through the orange indicator and organiser contact. The course
  supplies cues and the road interaction. Charging is an off-track exchange.
  Putting the driver inside the system boundary would describe a combined
  driver-vehicle system and hide the intervention interfaces. The selected
  vehicle boundary keeps those interfaces visible for inspection. The model
  puts the ICS on board as required by IV 411.
  *(high — Chapters I and IV, model views)*
- **White box.** F1 runs the perceive, plan and motion-control sequence for
  the course, including obstacle avoidance and intermediate stops. F2
  disengages autonomy on hand release or driver intervention, removes
  autonomous command authority and clears both state indicators. F3
  physically isolates propulsion in an emergency via the independent
  fail-safe path and clears Autonomous State. The nominal driving, manual
  intervention and emergency isolation paths are allocated separately.
  *(high — model flows F1–F3)*
- **Architecture comparison.** A central onboard compute node is the
  integration reference. It keeps perception and control on the same host
  and avoids timing and stale-data failure modes introduced by an inter-node
  link. A distributed onboard design separates perception and control and
  can isolate compute loads. It requires a defined response to lost or stale
  scene data and a test for that failure. Both use the same vehicle
  interfaces, keep autonomous decisions on board and retain the independent
  emergency isolation path. *(medium — modelled design trade-off)*
- **Revision document.** This Markdown document accompanies the new model.
  The [original A6 report](../a6_system_model_v2/MBSE_A6_Never_Settlers.pdf)
  records the earlier assignment baseline. *(high — repository artifacts)*

## Open

- **Organiser instructions.** Confirm any event-specific continuation limit
  after the 8 min efficiency cutoff, the ADC briefing time, and any request
  for a Safety Driver camera or supplied telemetry. Chapter II §5 sets the
  efficiency time limit. The live schedule and organiser instructions supply
  the operational details. *(high — II 207, 237–242 and IV 405d, 407g,
  412g and 413)*
- **Verification.** Physical compliance, Prototype packaging and braking,
  electrical protection, safety intervention and track tests remain planned.
  This assignment baseline covers the selected design and its ADC flows.
  Event entry also requires reviewing the complete applicable rules for
  technical and safety inspection. *(high — IV 405 and model verification plans)*

## Sources

- *(high)* [Assignment brief and architecture guidance, Session 5](../../course_material/scripts/MBSE4B_5_Architecting%2BModelling.pdf#page=52),
  [requirements guidance, Session 4](../../course_material/scripts/MBSE4B_4_Functions%2BMoreRequirements.pdf#page=62)
  and [NASA A5 cheat sheet](../../misc/NASA_MBSE_a5_Cheat_Sheet1.pdf).
- *(high for artifact contents)* [A3 model](../a3_sem_rule_change_analysis/model/MBSE_A3_Never_Settlers_model.sysml),
  [A4 problem analysis](../a4_problem_understanding_and_model/MBSE_A4_Never_Settlers.pdf)
  and [original A6](../a6_system_model_v2/assignment.md).
- *(high)* [2027 Chapter I — Official Rules](../../course_material/shell_eco/Shell%20Eco-marathon%202027%20Official%20Rules%2C%20Chapter%20I%20-%20shell-eco-marathon-2027-official-rules-chapter-one.pdf)
  and [2027 Chapter IV — ADC](../../course_material/shell_eco/Shell%20Eco-marathon%202027%20Official%20Rules%2C%20Chapter%20IV_%20Autonomous%20Driving%20Competition%20-%20shell-eco-marathon-twenty-twentyseven-autonomous-competition-rules-chapter-iv-final-tagged.pdf)
  define the current baseline.
- *(high)* [Poland 2026 Chapter II](../../course_material/shell_eco/SEM%20Poland%20Chapter%20II%20Rules%202026%20-%20shell-eco-marathon-poland-2026-chapter-two-rules.pdf)
  supplies the Poland ADC settings used for design and verification. The [Poland 2027 event page](https://www.shellecomarathon.com/programme/poland-2027-mileage-challenge.html)
  confirms the selected event and competition.
- *(high)* [2025 Chapter III — Championship Series](../../course_material/shell_eco/Shell%20Eco-Marathon%202025%20Championship%20Series%20Rules%2C%20Chapter%203%20-%20shell-eco-marathon-2025-championship-series-rules-chapter-iii.pdf)
  is the current Championship Series reference. Articles 300–305 define
  the entry scope and the rules hierarchy within that competition.
