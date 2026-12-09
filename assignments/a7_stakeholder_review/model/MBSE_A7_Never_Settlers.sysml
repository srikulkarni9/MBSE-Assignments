package NeverSettlersA7 {
    doc /* MBSE4B Assignment 7. Start at ModelViews::reviewStart for the Never Settlers team's
       first stakeholder review of Shell Eco-marathon Poland 2027, Autonomous Driving
       Competition (ADC), Prototype, Battery Electric. A3's six logical parts are
       retained. Allocations describe design intent. The team and professor
       agreed to use the latest available editions until officially superseded:
       I and IV (2027), II (Poland 2026) and III (Championship Series 2025).
       III 300-305 limits Championship rules to qualified Urban Concept teams. This model
       follows A6 v2 and links the competition scenario to vehicle behaviour, requirements,
       architecture and planned evidence so the team can agree what to correct or verify. */

    package StakeholderExpectations {
        concern def <'N-01'> DemonstrateAutonomousVehicle {
            doc /* Demonstrate a safe, autonomous and energy-efficient run at SEM Poland 2027. Source: A4 section 1. */
        }
        action def <'G-01'> GainCompetitionAdmission;
        dependency from GainCompetitionAdmission to DemonstrateAutonomousVehicle;
        action def <'G-02'> DriveAutonomously;
        dependency from DriveAutonomously to DemonstrateAutonomousVehicle;
        action def <'G-03'> ProtectPeople;
        dependency from ProtectPeople to DemonstrateAutonomousVehicle;
        action def <'G-04'> UseEnergyEfficiently;
        dependency from UseEnergyEfficiently to DemonstrateAutonomousVehicle;
        action def <'G-05'> CommunicateEngineering;
        dependency from CommunicateEngineering to DemonstrateAutonomousVehicle;
        action def <'G-06'> DemonstrateMBSEPractice;
        dependency from DemonstrateMBSEPractice to DemonstrateAutonomousVehicle;
        action def <'G-07'> SustainCompliance;
        dependency from SustainCompliance to DemonstrateAutonomousVehicle;
        requirement def <'O-01'> PassInspectionFirstTime {
            doc /* Pass all inspection items on first presentation. A4 initial target. */
        }
        dependency from PassInspectionFirstTime to GainCompetitionAdmission;
        requirement def <'O-02'> CompleteAllSectors {
            doc /* Complete all three sectors in Autonomous State in at least one valid attempt. Source: II 240; IV 406c-d, 407e and 415a. */
        }
        dependency from CompleteAllSectors to DriveAutonomously;
        requirement def <'O-03'> ReliableAutonomy {
            doc /* Complete five consecutive full-course test runs without unplanned disengagement. A4 initial target. */
        }
        dependency from ReliableAutonomy to DriveAutonomously;
        requirement def <'O-04'> ZeroSafetyInfractions {
            doc /* Record zero safety-related infractions during the event. */
        }
        dependency from ZeroSafetyInfractions to ProtectPeople;
        requirement def <'O-05'> CompetitiveEfficiency {
            doc /* Place in the better half of the Prototype Battery Electric ADC entries. A4 initial target. */
        }
        dependency from CompetitiveEfficiency to UseEnergyEfficiently;
        requirement def <'O-06'> DeliverBusinessPresentation {
            doc /* Submit the PDF before the On-Track Challenge and use at most four presenters. 2027 Chapter IV Art. 414f-g. */
        }
        dependency from DeliverBusinessPresentation to CommunicateEngineering;
        requirement def <'O-07'> TraceableRequirements {
            doc /* By Project Review 1, trace every system requirement to its parent and allocation and identify a verification method. */
        }
        dependency from TraceableRequirements to DemonstrateMBSEPractice;
        requirement def <'O-08'> RuleChangeImpactControl {
            doc /* Assess rule-change impact within five working days. A4 initial target. */
        }
        dependency from RuleChangeImpactControl to SustainCompliance;
    }

    package Exchanges {
        private import ScalarValues::*;

        item def CourseCues {
            doc /* Boundaries, signs, stop lines, obstacles and start/finish markings. */
        }
        item def StartSignal;
        item def HandDeviceStates {
            attribute leftActive : Boolean;
            attribute rightActive : Boolean;
        }
        item def ManualControlInput;
        item def EmergencyShutdownRequest;
        item def VehicleMotion;
        item def RoadCondition;
        item def ChargingEnergy;
        item def ElectricalPower;
        item def ElectricalEnergyRecord;
        item def SceneEstimate;
        item def MotionPlan;
        item def MotionCommand;
        item def VehicleFeedback;
        item def AutonomyRelease;
        item def IsolationCommand;
        item def PropulsionIsolation;
        enum def AuthorityKind {
            enum manual;
            enum autonomous;
            enum emergencyIsolated;
        }
        item def ControlAuthority {
            attribute mode : AuthorityKind;
        }
        item def AutonomousIndication { attribute lampOn : Boolean; }
        item def OrganiserContact { attribute closed : Boolean; }

        port def CourseInput { in item cues : CourseCues; }
        port def StartInput { in item signal : StartSignal; }
        port def HandInput { in item devices : HandDeviceStates; }
        port def ManualInput { in item control : ManualControlInput; }
        port def ShutdownInput { in item request : EmergencyShutdownRequest; }
        port def RoadExchange {
            in item conditions : RoadCondition;
            out item motion : VehicleMotion;
        }
        port def ChargeInput { in item transfer : ChargingEnergy; }
        port def IndicatorOutput { out item indication : AutonomousIndication; }
        port def ContactOutput { out item contact : OrganiserContact; }
        port def SceneOutput { out item scene : SceneEstimate; }
        port def MotionOutput { out item command : MotionCommand; }
        port def FeedbackOutput { out item feedback : VehicleFeedback; }
        port def ReleaseOutput { out item release : AutonomyRelease; }
        port def IsolationOutput { out item isolation : IsolationCommand; }
        port def IsolatedOutput { out item status : PropulsionIsolation; }
        port def AuthorityOutput { out item authority : ControlAuthority; }
        port def PowerOutput { out item power : ElectricalPower; }
        port def EnergyRecordOutput { out item record : ElectricalEnergyRecord; }
    }

    package LogicalModel {
        private import Exchanges::*;

        part def VehicleBoundary {
            doc /* System of interest: the Battery Electric Prototype in its Poland 2027 ADC configuration. The driver is
               a human actor outside the system boundary and physically on board. */
            port course : CourseInput;
            port startCommand : StartInput;
            port hands : HandInput;
            port manualControls : ManualInput;
            port driverShutdown : ShutdownInput;
            port externalShutdown : ShutdownInput;
            port road : RoadExchange;
            port charge : ChargeInput;
            port lamp : IndicatorOutput;
            port organiserStatus : ContactOutput;
        }
        part def SafetyDriver {
            port hands : ~HandInput;
            port controls : ~ManualInput;
            port shutdown : ~ShutdownInput;
        }
        part def CompetitionOfficials {
            port startCommand : ~StartInput;
            port shutdown : ~ShutdownInput;
            port observeLamp : ~IndicatorOutput;
            port receiveStatus : ~ContactOutput;
        }
        part def CompetitionCourse {
            port cues : ~CourseInput;
            port road : ~RoadExchange;
        }
        part def ChargingEquipment {
            port charge : ~ChargeInput;
        }
        part def ProjectTeam;

        part def Perception {
            port course : CourseInput;
            port scene : SceneOutput;
            port motionFeedback : ~FeedbackOutput;
        }
        part def AutonomousControl {
            doc /* Logical home of the ICS. The ICS owns the driving decisions,
               Autonomous State and external state reporting. */
            port scene : ~SceneOutput;
            port startCommand : StartInput;
            port release : ~ReleaseOutput;
            port emergencyStatus : ~IsolatedOutput;
            port motionFeedback : ~FeedbackOutput;
            port power : ~PowerOutput;
            port motionCommand : MotionOutput;
            port authority : AuthorityOutput;
            port lamp : IndicatorOutput;
            port organiserStatus : ContactOutput;
        }
        part def VehicleMotionControl {
            port autonomousCommand : ~MotionOutput;
            port authority : ~AuthorityOutput;
            port manualControls : ManualInput;
            port power : ~PowerOutput;
            port road : RoadExchange;
            port feedback : FeedbackOutput;
        }
        part def SafetyMonitoring {
            port handDevices : HandInput;
            port driverControlInput : ManualInput;
            port driverShutdown : ShutdownInput;
            port externalShutdown : ShutdownInput;
            port release : ReleaseOutput;
            port isolation : IsolationOutput;
        }
        part def ElectricalEnergy {
            port charge : ChargeInput;
            port isolation : ~IsolationOutput;
            port isolationStatus : IsolatedOutput;
            port icsPower : PowerOutput;
            port motionPower : PowerOutput;
            port energyUsed : EnergyRecordOutput;
        }
        part def VehicleStructure {
            doc /* Chassis, cockpit, restraint, ballast and mounting provisions. */
        }

        part def 'Autonomous Vehicle' :> VehicleBoundary {
            part PerceptionSystem : Perception {
                doc /* Course-facing sensors and perception processing build a scene estimate from course cues and motion feedback.
                   The F1 allocation assigns driveCourse.perceive here. The scene port feeds AutonomousControlSystem.scene. */
            }
            part AutonomousControlSystem : AutonomousControl {
                doc /* The onboard ICS uses the scene and feedback to plan path and speed and command vehicle motion.
                   The F1 allocations assign driveCourse.plan and driveCourse.commandMotion here.
                   The motionCommand port feeds VehicleMotionSystem.autonomousCommand. */
            }
            part VehicleMotionSystem : VehicleMotionControl {
                doc /* Steering, traction and braking act on commands under the current authority and feed back vehicle motion.
                   The F1 allocation assigns driveCourse.actOnRoad here. */
            }
            part SafetySystem : SafetyMonitoring {
                doc /* The driver controls and external shutdown feed monitoring for authority release and independent energy isolation. */
            }
            part ElectricalEnergySystem : ElectricalEnergy {
                doc /* The propulsion battery and power system supply the ICS and motion systems and provide physical propulsion isolation. */
            }
            part VehiclePlatform : VehicleStructure {
                doc /* The chassis and cockpit support the driver, restraint, ballast and equipment mounting. */
            }

            bind course = PerceptionSystem.course;
            bind startCommand = AutonomousControlSystem.startCommand;
            bind hands = SafetySystem.handDevices;
            bind manualControls = SafetySystem.driverControlInput;
            bind manualControls = VehicleMotionSystem.manualControls;
            bind driverShutdown = SafetySystem.driverShutdown;
            bind externalShutdown = SafetySystem.externalShutdown;
            bind road = VehicleMotionSystem.road;
            bind charge = ElectricalEnergySystem.charge;
            bind lamp = AutonomousControlSystem.lamp;
            bind organiserStatus = AutonomousControlSystem.organiserStatus;

            connect PerceptionSystem.scene to AutonomousControlSystem.scene;
            connect VehicleMotionSystem.feedback to PerceptionSystem.motionFeedback;
            connect VehicleMotionSystem.feedback to AutonomousControlSystem.motionFeedback;
            connect AutonomousControlSystem.motionCommand to VehicleMotionSystem.autonomousCommand;
            connect AutonomousControlSystem.authority to VehicleMotionSystem.authority;
            connect SafetySystem.release to AutonomousControlSystem.release;
            connect SafetySystem.isolation to ElectricalEnergySystem.isolation;
            connect ElectricalEnergySystem.isolationStatus to AutonomousControlSystem.emergencyStatus;
            connect ElectricalEnergySystem.icsPower to AutonomousControlSystem.power;
            connect ElectricalEnergySystem.motionPower to VehicleMotionSystem.power;
        }

        part def ADCContext {
            doc /* The course supplies cues and road interaction. The on-board Safety Driver supplies
               hand-device and manual inputs and can request shutdown. Competition officials provide the
               start signal, can request external shutdown and receive the vehicle's Autonomous State. */
            part vehicle : VehicleBoundary;
            part safetyDriver : SafetyDriver;
            part officials : CompetitionOfficials;
            part course : CompetitionCourse;
            part charger : ChargingEquipment;

            connect course.cues to vehicle.course;
            connect course.road to vehicle.road;
            connect officials.startCommand to vehicle.startCommand;
            connect safetyDriver.hands to vehicle.hands;
            connect safetyDriver.controls to vehicle.manualControls;
            connect safetyDriver.shutdown to vehicle.driverShutdown;
            connect officials.shutdown to vehicle.externalShutdown;
            connect vehicle.lamp to officials.observeLamp;
            connect vehicle.organiserStatus to officials.receiveStatus;
            connect charger.charge to vehicle.charge;
        }

        part vehicleDesign : 'Autonomous Vehicle';
        part team : ProjectTeam;
        part context : ADCContext {
            part redefines vehicle = vehicleDesign;
        }
    }

    package FunctionalAnalysis {
        private import Exchanges::*;
        private import LogicalModel::vehicleDesign;

        action <F1> driveCourse {
            doc /* Nominal attempt, with the ICS in Autonomous State and propulsion available.
               Repeat the perceive-plan-control loop through all three sectors until the rear clears
               the finish line. Include obstacle avoidance, complete intermediate sector stops
               and resumption, retaining Autonomous State through those stops. For the sector stop,
               follow perceive, plan, commandMotion and actOnRoad from line detection to zero speed
               and resumption. See ★ 2027 SR-ADC-103 and checkSectorStopPosition. */
            in item courseCues : CourseCues;
            in item startSignal : StartSignal;
            in item currentAuthority : ControlAuthority;
            in item feedback : VehicleFeedback;
            out item motion : VehicleMotion = actOnRoad.motion;

            action perceive {
                doc /* For a sector stop, use course cues and motion feedback to estimate the stop
                   line and the vehicle's approach. Pass the scene estimate to plan. */
                in item cues : CourseCues = driveCourse.courseCues;
                in item motionFeedback : VehicleFeedback = driveCourse.feedback;
                out item scene : SceneEstimate;
            }
            action plan {
                doc /* Check that the start signal has arrived. Plan a path and target speed
                   inside the course, around obstacles and to a compliant stop or finish. For ★ 2027
                   SR-ADC-103, target zero speed with the front at most 3.5 m short of the line and
                   the whole vehicle on the approach side. Allow margin for estimation and braking
                   variation while staying within that window. */
                in item scene : SceneEstimate;
                in item startCommand : StartSignal = driveCourse.startSignal;
                out item motionPlan : MotionPlan;
            }
            action commandMotion {
                doc /* Translate the planned approach speed into steering, traction or braking
                   commands, using motion feedback as the car slows. */
                in item motionPlan : MotionPlan;
                in item motionFeedback : VehicleFeedback = driveCourse.feedback;
                out item command : MotionCommand;
            }
            action actOnRoad {
                doc /* Apply steering, traction and braking commands only with current
                   Autonomous authority. At the intermediate line, brake to a complete stop then
                   resume before the stationary time exceeds 30 s. The planned checkSectorStopPosition
                   uses a calibrated line reference, speed trace and timed imagery. At zero speed it
                   records the front gap and the whole vehicle envelope, then timestamps the restart.
                   The linked requirement is ★ 2027 SR-ADC-103 (Chapter IV Art. 407(e)(ii)).
                   Hand release or driver intervention follows F2. */
                in item command : MotionCommand;
                in item authority : ControlAuthority = driveCourse.currentAuthority;
                out item motion : VehicleMotion;
            }

            first start then perceive;
            succession flow perceive.scene to plan.scene;
            succession flow plan.motionPlan to commandMotion.motionPlan;
            succession flow commandMotion.command to actOnRoad.command;
            first actOnRoad then done;
        }

        allocate driveCourse.perceive to vehicleDesign.PerceptionSystem;
        allocate driveCourse.plan to vehicleDesign.AutonomousControlSystem;
        allocate driveCourse.commandMotion to vehicleDesign.AutonomousControlSystem;
        allocate driveCourse.actOnRoad to vehicleDesign.VehicleMotionSystem;

        action <F2> disengageAutonomy {
            doc /* Trigger: release of either independent hand device or a driver input
               that influences motion. End Autonomous State immediately. An attempt in
               progress becomes invalid. F3 describes emergency energy isolation. */
            in item devices : HandDeviceStates;
            in item driverInput : ManualControlInput;
            out item authority : ControlAuthority = revokeAuthority.authority;
            out item indication : AutonomousIndication = updateStatus.indication;
            out item contact : OrganiserContact = updateStatus.contact;

            action detectIntervention {
                in item devices : HandDeviceStates = disengageAutonomy.devices;
                in item driverInput : ManualControlInput = disengageAutonomy.driverInput;
                out item release : AutonomyRelease;
            }
            action revokeAuthority {
                doc /* Remove autonomous command authority. Preserve the driver control
                   path when propulsion has not been isolated. */
                in item release : AutonomyRelease;
                out item authority : ControlAuthority;
            }
            action removeAutonomousCommand {
                in item authority : ControlAuthority;
            }
            action updateStatus {
                doc /* The ICS turns the indicator off and opens the organiser contact. */
                in item authority : ControlAuthority;
                out item indication : AutonomousIndication;
                out item contact : OrganiserContact;
            }

            first start then detectIntervention;
            succession flow detectIntervention.release to revokeAuthority.release;
            succession flow revokeAuthority.authority to removeAutonomousCommand.authority;
            succession flow revokeAuthority.authority to updateStatus.authority;
        }

        allocate disengageAutonomy.detectIntervention to vehicleDesign.SafetySystem;
        allocate disengageAutonomy.revokeAuthority to vehicleDesign.AutonomousControlSystem;
        allocate disengageAutonomy.removeAutonomousCommand to vehicleDesign.VehicleMotionSystem;
        allocate disengageAutonomy.updateStatus to vehicleDesign.AutonomousControlSystem;

        action <F3> isolatePropulsionInEmergency {
            doc /* Emergency shutdown from the internal or external device, or a
               fail-safe open-circuit fault. The Battery Electric isolation path is independent of ICS and power-controller logic. */
            in item request : EmergencyShutdownRequest;
            out item status : PropulsionIsolation = isolateEnergy.status;

            action tripShutdown {
                in item request : EmergencyShutdownRequest = isolatePropulsionInEmergency.request;
                out item trip : IsolationCommand;
            }
            action isolateEnergy {
                doc /* Physically isolate the propulsion battery and disable propulsion. */
                in item trip : IsolationCommand;
                out item status : PropulsionIsolation;
            }
            action endAutonomousState {
                doc /* The ICS cancels autonomous authority if powered. The lamp is off
                   and the normally open organiser contact opens or remains open. */
                in item status : PropulsionIsolation;
                out item indication : AutonomousIndication;
                out item contact : OrganiserContact;
            }

            first start then tripShutdown;
            succession flow tripShutdown.trip to isolateEnergy.trip;
            succession flow isolateEnergy.status to endAutonomousState.status;
            first endAutonomousState then done;
        }

        allocate isolatePropulsionInEmergency.tripShutdown to vehicleDesign.SafetySystem;
        allocate isolatePropulsionInEmergency.isolateEnergy to vehicleDesign.ElectricalEnergySystem;
        allocate isolatePropulsionInEmergency.endAutonomousState to vehicleDesign.AutonomousControlSystem;
    }

    package VehicleBaseline {
        doc /* ADC vehicle requirements for the Battery Electric Prototype. Verification is planned. */
        private import StakeholderExpectations::*;
        private import LogicalModel::*;

        requirement <'SR-ADC-101'> startAttempt {
            doc /* The vehicle shall wait behind the start line until the start signal and fully cross the line within 60 s after the signal.
               Source: IV 407b-d. Planned verification: Track test: timestamp the signal and the full crossing. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from startAttempt to CompleteAllSectors;
        allocate startAttempt to vehicleDesign.AutonomousControlSystem;

        requirement <'SR-ADC-102'> trackEnvelope {
            doc /* During an attempt the vehicle shall stay entirely inside the course boundary and avoid contact with obstacles or barriers.
               Source: IV 407e(i),(iii); 408. Planned verification: Track test: observe the full vehicle envelope and record contact. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from trackEnvelope to CompleteAllSectors;
        allocate trackEnvelope to vehicleDesign.VehicleMotionSystem;

        requirement <'SR-ADC-103'> '★ 2027 SR-ADC-103 sectorStop' {
            doc /* At each intermediate sector stop line the vehicle shall stop fully with its front at most 3.5 m short, without crossing the line during the stop. It shall resume before the stationary time exceeds 30 s.
               Source: IV 406d; 407e(ii),f. Planned verification: Track test: measure stop position, zero speed and dwell.
               2026 Chapter IV 407(e)(ii), p. 6 set a complete stop within 3.5 m of each stop line.
               2027 Chapter IV 407(e)(ii), p. 5 specifies the approach side and vehicle front as the distance reference
               and prohibits any part of the vehicle from crossing the line at the stop. In F1, plan braking with
               margin before the line. In checkSectorStopPosition, record front distance and full vehicle envelope. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from '★ 2027 SR-ADC-103 sectorStop' to CompleteAllSectors;
        allocate '★ 2027 SR-ADC-103 sectorStop' to vehicleDesign.VehicleMotionSystem;

        requirement <'SR-ADC-104'> autonomousFinish {
            doc /* For an efficiency result, the vehicle shall fully cross the finish within 8 min and remain in Autonomous State from front crossing at the start until rear crossing at the finish.
               Source: II 238; IV 407e(iv)-(v),g; 409. See SR-ADC-110 for the course configuration. Planned verification: Compare authority and crossing timestamps with the 8 min limit. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from autonomousFinish to CompleteAllSectors;
        allocate autonomousFinish to vehicleDesign.AutonomousControlSystem;

        requirement <'SR-ADC-105'> onboardControl {
            doc /* The vehicle shall use a securely mounted, vehicle-powered Internal Computer System (ICS) for all autonomous driving decisions during an attempt. Remote control, external computing and wireless intervention are prohibited during an attempt.
               Source: IV 411b-c. Planned verification: Inspection and test: review power and mounting, then demonstrate operation without external control or computing. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from onboardControl to CompleteAllSectors;
        allocate onboardControl to vehicleDesign.AutonomousControlSystem;

        requirement <'SR-ADC-106'> independentHandDevices {
            doc /* The vehicle shall provide two independent, vehicle-mounted devices, one per hand inside the cockpit and off the steering wheel. Both must be held to enter and maintain Autonomous State. Their placement shall prevent steering-wheel operation or reach during activation.
               Source: IV 405e; 412f. Planned verification: Inspection and test: check placement and operate each device independently. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from independentHandDevices to ZeroSafetyInfractions;
        allocate independentHandDevices to vehicleDesign.SafetySystem;

        requirement <'SR-ADC-107'> endAutonomousAuthority {
            doc /* The vehicle shall immediately end Autonomous State on release of either hand device or any safety-driver input that influences vehicle control.
               Source: IV 405b; 412a-c,f. Planned verification: Controlled test: release left, release right and apply driver control input separately. Observe authority and record response time. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from endAutonomousAuthority to ZeroSafetyInfractions;
        allocate endAutonomousAuthority to vehicleDesign.SafetySystem;

        requirement <'SR-ADC-108'> indicateAutonomousState {
            doc /* The ICS shall exclusively control a roof-mounted orange indicator lit only in Autonomous State, visible from all directions at 50 m or more in bright daylight.
               Source: IV 412d. Planned verification: Inspection and demonstration: check exclusive control and visibility around the vehicle. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from indicateAutonomousState to ZeroSafetyInfractions;
        allocate indicateAutonomousState to vehicleDesign.AutonomousControlSystem;

        requirement <'SR-ADC-109'> reportAutonomousState {
            doc /* The ICS shall close the normally open organiser status contact only in Autonomous State and leave it open in every other state.
               Source: IV 412e. Planned verification: Electrical test: check the contact in autonomous, manual and unpowered conditions. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from reportAutonomousState to ZeroSafetyInfractions;
        allocate reportAutonomousState to vehicleDesign.AutonomousControlSystem;

        requirement <'SR-ADC-110'> eventParameters {
            doc /* The vehicle shall negotiate the 1.30 km course with three sectors and the designated obstacle-avoidance section, stopping at the intermediate sector stop lines and crossing the final sector at the finish. The efficiency time limit is 8 min. Track coordinates are available from the Data and Telemetry Portal.
               Event procedure: Up to one scored attempt per session, with no carryover for a missed session. The best result counts. Practice attempts are unlimited in practice sessions, with a reasonable effort to finish within 8 min.
               Status: provisional Poland 2026 Chapter II planning basis pending Poland 2027 event instructions.
               Source: II 237-240 (agreed A6 planning edition); IV 406c-d, 407e(iv), 409, 415. Planned verification: Run a representative timed attempt and check all three sector crossings, intermediate stops and obstacle avoidance. Check the session results against the attempt rules. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from eventParameters to CompleteAllSectors;
        allocate eventParameters to vehicleDesign.AutonomousControlSystem;

        requirement <'SR-SAF-003'> failSafeShutdown {
            doc /* The vehicle shall provide a fail-safe emergency shutdown that disables its energy supply and propulsion.
               Source: I 37a-b. Planned verification: Design review and controlled test: assess and test representative open-circuit faults. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from failSafeShutdown to ZeroSafetyInfractions;
        allocate failSafeShutdown to vehicleDesign.SafetySystem;

        requirement <'SR-SAF-004'> twoShutdownControls {
            doc /* The vehicle shall provide a driver-reachable internal shutdown and a rear external shutdown on fixed bodywork. The marked external device shall be red, protruding, latching and reset only by rotation.
               Source: I 37g-h. Planned verification: Inspection and test: check location, marking, accessibility and operation of each device. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from twoShutdownControls to ZeroSafetyInfractions;
        allocate twoShutdownControls to vehicleDesign.SafetySystem;

        requirement <'SR-SAF-019'> secureBallastIfRequired {
            doc /* Where driver weight requires ballast, the vehicle shall secure compliant ballast outside the driver compartment in at most three locations and provide a seal passage of at least 7 mm. Adjustment or removal shall break the seal.
               Source: I 20c(i-iv). Planned verification: Inspect ballast material, locations, fixings, seal hole and seal. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from secureBallastIfRequired to ZeroSafetyInfractions;
        allocate secureBallastIfRequired to vehicleDesign.VehiclePlatform;

        requirement <'SR-SAF-101'> restrainSafetyDriver {
            doc /* The vehicle shall carry the Safety Driver during an attempt and provide an effective harness with at least five mounting points rated for at least 200 N in any direction per point. The harness shall be worn whenever the vehicle moves.
               Source: I 29a,c-d; IV 405c,e. Planned verification: Inspection and evidence review: check harness, seat and evidence for each mounting point. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from restrainSafetyDriver to ZeroSafetyInfractions;
        allocate restrainSafetyDriver to vehicleDesign.VehiclePlatform;

        requirement <'SR-SAF-102'> protectDriverFootSpace {
            doc /* The vehicle shall provide at least 100 mm of crush space between the front body and the driver's feet.
               Source: I 25a(ii). Planned verification: Measure the spacing with the driver in position. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from protectDriverFootSpace to ZeroSafetyInfractions;
        allocate protectDriverFootSpace to vehicleDesign.VehiclePlatform;

        requirement <'SR-SAF-103'> steeringControl {
            doc /* The vehicle shall steer primarily through the front wheels. Electrically operated indirect steering, if used, shall default to a safe state on detected faults and on emergency power removal.
               Source: I 32a,d(iii-iv). Planned verification: Inspect steering and check the safe state in controlled fault and power-loss tests where applicable. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from steeringControl to ZeroSafetyInfractions;
        allocate steeringControl to vehicleDesign.VehicleMotionSystem;

        requirement <'SR-SAF-005'> isolatePropulsionBattery {
            doc /* Emergency shutdown shall physically isolate the propulsion battery with an air gap after short-circuit protection and before the vehicle electrical system. Isolation shall not be driven by a power controller or other logic. Any relay used shall be normally open.
               Source: I 37e. Planned verification: Inspect the isolation path and verify de-energisation in a controlled test. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from isolatePropulsionBattery to ZeroSafetyInfractions;
        allocate isolatePropulsionBattery to vehicleDesign.ElectricalEnergySystem;

        requirement <'SR-P-005'> prototypeDriverBallast {
            doc /* The driver weight, including full driving gear and communications equipment, shall be at least 50.0 kg or be made up to 50.0 kg using vehicle ballast per SR-SAF-019.
               Source: I 20a-c. Planned verification: Weigh the driver with gear and communications equipment and verify any required ballast mass. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from prototypeDriverBallast to PassInspectionFirstTime;
        allocate prototypeDriverBallast to vehicleDesign.VehiclePlatform;

        requirement <'SR-SAF-104'> batteryElectricProtection {
            doc /* The drivetrain shall use one lithium-based propulsion storage device and at most two electric motors. The onboard BMS shall automatically isolate the propulsion battery if a monitored value leaves its design range. The vehicle shall stay at or below 60 V by design and mount the battery securely outside the cockpit behind the bulkhead. A purpose-built motor controller is optional in ADC.
               Source: I 57a,d; 66a-e; IV 402b(vi). Planned verification: Review the energy inventory, voltage ratings and packaging. Test BMS isolation at the specified limits. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from batteryElectricProtection to ZeroSafetyInfractions;
        allocate batteryElectricProtection to vehicleDesign.ElectricalEnergySystem;

        requirement <'SR-ADC-111'> measureDevelopmentEfficiency {
            doc /* For a valid development attempt, record distance and electrical energy used and express efficiency in km/kWh.
               Source: A4 G-04 and O-05; IV 415a-b and Table 1 (unit). Planned verification: Test: review distance and energy logs and recompute the efficiency metric. This is a team design requirement. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from measureDevelopmentEfficiency to CompetitiveEfficiency;
        allocate measureDevelopmentEfficiency to vehicleDesign.ElectricalEnergySystem;

        requirement <'SR-P-101'> prototypeRunningGearAndEnvelope {
            doc /* Use three or four running wheels in continuous road contact. Prototype limits are height < 1000 mm, track width >= 500 mm, height/track width < 1.25, wheelbase >= 1000 mm, width <= 1300 mm, length <= 3500 mm and mass <= 140 kg excluding the driver. The ADC exception allows exceeding maximum dimensions only to accommodate autonomous sensors or related equipment.
               Source: I 25a(i); 39a-h; IV 402b(iv). Planned verification: Inspect running-wheel contact, measure the vehicle and weigh it. Check any dimensional exception against the equipment that requires it. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from prototypeRunningGearAndEnvelope to PassInspectionFirstTime;
        allocate prototypeRunningGearAndEnvelope to vehicleDesign.VehiclePlatform;

        requirement <'SR-P-102'> prototypeTurningAndBraking {
            doc /* The outer wheel shall follow a 90-degree arc of at most 8 m radius in either direction without tyre contact with the body or chassis. Provide two hydraulic brake systems, one per axle, that can be operated together and can each stop the vehicle separately on a 20% incline. Use the driver controls and circuits specified in Article 43.
               Source: I 42; 43a-b. Planned verification: Demonstrate the turning manoeuvre, inspect the two circuits and test each brake system separately on the incline. */
            subject target : 'Autonomous Vehicle';
        }
        dependency from prototypeTurningAndBraking to PassInspectionFirstTime;
        allocate prototypeTurningAndBraking to vehicleDesign.VehicleMotionSystem;
    }

    package ProcessBaseline {
        doc /* Team obligations tracked alongside the vehicle requirements. */
        private import StakeholderExpectations::*;
        private import LogicalModel::*;

        requirement <'SR-PRJ-003'> registerForADC {
            doc /* The team shall register separately for ADC, provide readiness evidence and pass the applicable inspection and engagement/disengagement demonstration. The Safety Driver and Team Manager shall attend the ADC briefing. Check the official Results app for the briefing schedule and the organiser's instructions for any driver-monitoring camera or supplied telemetry.
               Source: II 207; IV 403b; 404; 405a-b,d; 412g; 413. Planned verification: Review registration and inspection evidence, record briefing attendance, and confirm requested equipment is installed. */
            subject target : ProjectTeam;
        }
        dependency from registerForADC to PassInspectionFirstTime;
        allocate registerForADC to team;

        requirement <'SR-PRJ-101'> submitBusinessPresentation {
            doc /* The team shall participate to be ranked, submit its presentation PDF before the On-Track Challenge and use no more than four student presenters.
               Source: IV 414b,f-g. Planned verification: Review the submitted PDF timestamp and presenter roster. */
            subject target : ProjectTeam;
        }
        dependency from submitBusinessPresentation to DeliverBusinessPresentation;
        allocate submitBusinessPresentation to team;

        requirement <'SR-DOC-003'> maintainRuleTrace {
            doc /* The team shall record the season and clause for each regulatory requirement, assess the effect of revisions, update affected model elements under their stable IDs and repeat the applicable checks.
               Source: A4 section 2 and U-1. Planned verification: Audit baseline records and the impact trail for a rule revision. */
            subject target : ProjectTeam;
        }
        dependency from maintainRuleTrace to RuleChangeImpactControl;
        allocate maintainRuleTrace to team;

        requirement <'SR-DOC-101'> traceBaselineRequirements {
            doc /* The team shall record the parent objective, allocation and planned verification for every A6 baseline requirement.
               Source: A4 O-07. Planned verification: Audit the baseline model and verification register for complete coverage. */
            subject target : ProjectTeam;
        }
        dependency from traceBaselineRequirements to TraceableRequirements;
        allocate traceBaselineRequirements to team;
    }

    package ICSArchitectures {
        private import LogicalModel::*;
        private import FunctionalAnalysis::*;

        part def ComputeNode;
        part def CentralisedICS {
            doc /* Reference architecture for integration. A single onboard compute node executes perception,
               planning and control. A separate safety monitor and the independent
               emergency isolation path are retained. */
            part onboardCompute : ComputeNode;
            part safetyMonitor : SafetyMonitoring;
            part propulsionEnergy : ElectricalEnergy;
            allocate driveCourse.perceive to onboardCompute;
            allocate driveCourse.plan to onboardCompute;
            allocate driveCourse.commandMotion to onboardCompute;
            allocate disengageAutonomy.detectIntervention to safetyMonitor;
            allocate isolatePropulsionInEmergency.isolateEnergy to propulsionEnergy;
        }
        comment onboardComputeDecision about CentralisedICS, DistributedICS
        /* Question: Which onboard compute arrangement should we integrate against?
           Selected option: CentralisedICS. Use one vehicle-powered onboard node for perception, planning and control.
           Alternative: DistributedICS. Separate perception and control onto two onboard nodes.
           Trade-off: Perception and control exchange scene data locally on CentralisedICS, avoiding
           the timing and stale-data dependency of an inter-node link.
           Check compute headroom on the shared node. DistributedICS can separate compute loads and requires
           a specified, tested response to missing or stale scene data. Both retain independent emergency isolation.
           Status: A6 v2 integration reference. Production selection and capacity evidence remain open. */

        part def DistributedICS {
            doc /* Design alternative. Perception and motion control run on separate onboard
               nodes within the ICS boundary. Loss or staleness of inter-node data
               needs an explicit response and verification. */
            part perceptionCompute : ComputeNode;
            part controlCompute : ComputeNode;
            part safetyMonitor : SafetyMonitoring;
            part propulsionEnergy : ElectricalEnergy;
            allocate driveCourse.perceive to perceptionCompute;
            allocate driveCourse.plan to controlCompute;
            allocate driveCourse.commandMotion to controlCompute;
            allocate disengageAutonomy.detectIntervention to safetyMonitor;
            allocate isolatePropulsionInEmergency.isolateEnergy to propulsionEnergy;
        }
    }

    package FunctionRequirementTrace {
        private import FunctionalAnalysis::*;
        private import VehicleBaseline::*;

        dependency from driveCourse to startAttempt, trackEnvelope, autonomousFinish, onboardControl, eventParameters;
        dependency stopFunctionTrace from driveCourse to '★ 2027 SR-ADC-103 sectorStop';
        dependency from disengageAutonomy to independentHandDevices, endAutonomousAuthority, indicateAutonomousState, reportAutonomousState;
        dependency from isolatePropulsionInEmergency to failSafeShutdown, twoShutdownControls, isolatePropulsionBattery, indicateAutonomousState, reportAutonomousState;
    }

    package ReviewEvidence {
        doc /* Source records and evidence plans used in the review. Vehicle evidence is still to be collected. */

        comment chapterI2027
        /* Shell Eco-marathon 2027 Official Rules, Chapter I. Global vehicle, electrical and safety rules.
           The Prototype Battery Electric selections include Art. 37 (shutdown) and Art. 66 (electrical protection). */

        comment polandChapterII2026 about VehicleBaseline::eventParameters
        /* Shell Eco-marathon Poland 2026 Official Rules, Chapter II, Arts. 237-242. Provisional event inputs:
           1.30 km, three sectors, obstacle section and 8 min efficiency limit. Reconfirm for Poland 2027. */

        comment chapterIII2025
        /* Shell Eco-marathon 2025 Championship Series Rules, Chapter III, Arts. 300-305.
           This separate competition is for qualified Urban Concept teams. The Prototype ADC review uses Chapters I, II and IV. */

        comment chapterIV2027 about VehicleBaseline::'★ 2027 SR-ADC-103 sectorStop'
        /* Shell Eco-marathon 2027 Official Rules, Chapter IV. ADC operation, safety and autonomous systems.
           Art. 407(e)(ii), p. 5 defines the approach-side stop using the vehicle front and the entire envelope. */

        comment chapterIV2026 about VehicleBaseline::'★ 2027 SR-ADC-103 sectorStop'
        /* Shell Eco-marathon 2026 Official Rules, Chapter IV v1.1, Art. 407(e)(ii), p. 6.
           Baseline for comparison: complete stop within 3.5 m of each designated line. */

        verification checkSectorStopPosition {
            doc /* Planned track test. For each intermediate line, capture a calibrated line reference,
               speed trace and timed imagery covering the full vehicle envelope. At the stationary position,
               check the front is at most 3.5 m before the line and that no part crosses it during the stop.
               Confirm zero speed and resumption within 30 s. Record conditions and the measurements per line. */
            subject testVehicle : LogicalModel::'Autonomous Vehicle';
            objective {
                verify VehicleBaseline::'★ 2027 SR-ADC-103 sectorStop';
            }
        }

        verification checkAutonomyDisengagement {
            doc /* Planned controlled test. Independently release each hand device and apply a driver input
               affecting motion. Capture the trigger and the authority-loss timestamp. Check command removal,
               lamp off and organiser contact open. Agree the measurement resolution for immediate response. */
            subject testVehicle : LogicalModel::'Autonomous Vehicle';
            objective {
                verify VehicleBaseline::endAutonomousAuthority;
                verify VehicleBaseline::indicateAutonomousState;
                verify VehicleBaseline::reportAutonomousState;
            }
        }

        verification checkEmergencyIsolation {
            doc /* Planned design review and controlled test. Inspect the physical air-gap path, then exercise the
               internal and external controls and representative open-circuit faults. Record isolation and loss of
               propulsion, including the response when the ICS is unavailable. */
            subject testVehicle : LogicalModel::'Autonomous Vehicle';
            objective {
                verify VehicleBaseline::failSafeShutdown;
                verify VehicleBaseline::twoShutdownControls;
                verify VehicleBaseline::isolatePropulsionBattery;
            }
        }

        verification reviewOnboardControl {
            doc /* Planned inspection and demonstration. Review mounting and vehicle power, then demonstrate
               that perception, planning and control run on board during a representative attempt. For the central
               reference, run the full perception, planning and control chain under representative sensor load.
               Log processing times and remaining margin against all processing deadlines. Reopen the
               distributed option if any deadline is missed. If pursued, test missing or stale scene data. */
            subject testVehicle : LogicalModel::'Autonomous Vehicle';
            objective {
                verify VehicleBaseline::onboardControl;
            }
        }

        dependency stopRuleSource from VehicleBaseline::'★ 2027 SR-ADC-103 sectorStop' to chapterIV2027;
        dependency stopEvidenceTrace from checkSectorStopPosition to FunctionalAnalysis::driveCourse;
        dependency disengagementEvidenceTrace from checkAutonomyDisengagement to FunctionalAnalysis::disengageAutonomy;
        dependency isolationEvidenceTrace from checkEmergencyIsolation to FunctionalAnalysis::isolatePropulsionInEmergency;
        dependency computeDecisionBasis from ICSArchitectures::onboardComputeDecision
            to VehicleBaseline::onboardControl, FunctionalAnalysis::driveCourse, reviewOnboardControl;

        comment verificationStatus
        /* Available for review: A6 v2 requirements and design intent, A7 model trace links, the
           Chapter I and IV source records and the 2026-to-2027 Chapter IV stop comparison.
           Planned vehicle work covers the timed track run and stop position, driver intervention and
           emergency isolation, technical inspection and electrical checks, and onboard compute capacity.
           No completed vehicle test results are recorded in A7. */

        comment reviewQuestions
        /* Confirm the run sequence and driver and organiser interfaces. Identify a missing requirement or a
           provisional input that needs confirmation. Agree which physical check to run first, who owns it and
           which evidence to retain. Open inputs include the 2027 Poland settings, briefing, continuation limit,
           camera or telemetry instructions and compute capacity. Record feedback against the affected model ID. */
    }

package ReviewRequirementGroups {
    doc /* Presentation groups referencing the original baseline requirements. */
    package 'Autonomous operation' {
        alias 'SR-ADC-101 startAttempt' for VehicleBaseline::startAttempt;
        alias 'SR-ADC-102 trackEnvelope' for VehicleBaseline::trackEnvelope;
        alias '★ 2027 SR-ADC-103 sectorStop' for VehicleBaseline::'★ 2027 SR-ADC-103 sectorStop';
        alias 'SR-ADC-104 autonomousFinish' for VehicleBaseline::autonomousFinish;
        alias 'SR-ADC-105 onboardControl' for VehicleBaseline::onboardControl;
        alias 'SR-ADC-110 eventParameters' for VehicleBaseline::eventParameters;
    }
    package 'Safety' {
        alias 'SR-ADC-106 independentHandDevices' for VehicleBaseline::independentHandDevices;
        alias 'SR-ADC-107 endAutonomousAuthority' for VehicleBaseline::endAutonomousAuthority;
        alias 'SR-ADC-108 indicateAutonomousState' for VehicleBaseline::indicateAutonomousState;
        alias 'SR-ADC-109 reportAutonomousState' for VehicleBaseline::reportAutonomousState;
        alias 'SR-SAF-003 failSafeShutdown' for VehicleBaseline::failSafeShutdown;
        alias 'SR-SAF-004 twoShutdownControls' for VehicleBaseline::twoShutdownControls;
        alias 'SR-SAF-005 isolatePropulsionBattery' for VehicleBaseline::isolatePropulsionBattery;
        alias 'SR-SAF-019 secureBallastIfRequired' for VehicleBaseline::secureBallastIfRequired;
        alias 'SR-SAF-101 restrainSafetyDriver' for VehicleBaseline::restrainSafetyDriver;
        alias 'SR-SAF-102 protectDriverFootSpace' for VehicleBaseline::protectDriverFootSpace;
        alias 'SR-SAF-103 steeringControl' for VehicleBaseline::steeringControl;
    }
    package 'Vehicle and electrical' {
        alias 'SR-ADC-111 measureDevelopmentEfficiency' for VehicleBaseline::measureDevelopmentEfficiency;
        alias 'SR-SAF-104 batteryElectricProtection' for VehicleBaseline::batteryElectricProtection;
        alias 'SR-P-005 prototypeDriverBallast' for VehicleBaseline::prototypeDriverBallast;
        alias 'SR-P-101 prototypeRunningGearAndEnvelope' for VehicleBaseline::prototypeRunningGearAndEnvelope;
        alias 'SR-P-102 prototypeTurningAndBraking' for VehicleBaseline::prototypeTurningAndBraking;
    }
    package 'Team and project' {
        alias 'SR-PRJ-003 registerForADC' for ProcessBaseline::registerForADC;
        alias 'SR-PRJ-101 submitBusinessPresentation' for ProcessBaseline::submitBusinessPresentation;
        alias 'SR-DOC-003 maintainRuleTrace' for ProcessBaseline::maintainRuleTrace;
        alias 'SR-DOC-101 traceBaselineRequirements' for ProcessBaseline::traceBaselineRequirements;
    }
}

    package ModelViews {
        view reviewStart : StandardViewDefinitions::GeneralView {
            doc /* Goal and Scope. Demonstrate a safe, autonomous, energy-efficient run with the
               Battery Electric Prototype for the Shell Eco-marathon Poland 2027 ADC. The car waits
               for the start signal, drives autonomously, avoids the obstacle, stops at the designated
               lines and resumes to the finish. Expand ADCContext for the course, Safety Driver and
               official interfaces. The Safety Driver rides on board as a human actor outside the
               technical vehicle boundary. */
            expose StakeholderExpectations::DemonstrateAutonomousVehicle;
            expose LogicalModel::ADCContext;
            expose LogicalModel::ADCContext::vehicle;
            expose LogicalModel::ADCContext::course;
            expose LogicalModel::ADCContext::safetyDriver;
            expose LogicalModel::ADCContext::officials;
            render Views::asTreeDiagram;
        }
        view requirementsOverview : StandardViewDefinitions::GeneralView {
            doc /* Requirements Overview. Follow the category notes to the original
            requirements with their IDs, source, allocation and planned verification. Chapters I
            and IV provide the rules. SR-ADC-111 records a team design requirement, and SR-ADC-110
            uses the provisional Poland 2026 Chapter II planning basis. See ruleSources and
            stopRuleTrace for source details and the edition comparison. */

            expose VehicleBaseline::*;
            expose ProcessBaseline::*;

            expose requirementsOverview::autonomousOperation;
            comment autonomousOperation about
                VehicleBaseline::startAttempt,
                VehicleBaseline::trackEnvelope,
                VehicleBaseline::'★ 2027 SR-ADC-103 sectorStop',
                VehicleBaseline::autonomousFinish,
                VehicleBaseline::onboardControl,
                VehicleBaseline::eventParameters
            /* Autonomous operation */

            expose requirementsOverview::safety;
            comment safety about
                VehicleBaseline::independentHandDevices,
                VehicleBaseline::endAutonomousAuthority,
                VehicleBaseline::indicateAutonomousState,
                VehicleBaseline::reportAutonomousState,
                VehicleBaseline::failSafeShutdown,
                VehicleBaseline::twoShutdownControls,
                VehicleBaseline::isolatePropulsionBattery,
                VehicleBaseline::secureBallastIfRequired,
                VehicleBaseline::restrainSafetyDriver,
                VehicleBaseline::protectDriverFootSpace,
                VehicleBaseline::steeringControl
            /* Safety */

            expose requirementsOverview::vehicleAndElectrical;
            comment vehicleAndElectrical about
                VehicleBaseline::measureDevelopmentEfficiency,
                VehicleBaseline::batteryElectricProtection,
                VehicleBaseline::prototypeDriverBallast,
                VehicleBaseline::prototypeRunningGearAndEnvelope,
                VehicleBaseline::prototypeTurningAndBraking
            /* Vehicle and electrical */

            expose requirementsOverview::teamAndProject;
            comment teamAndProject about
                ProcessBaseline::registerForADC,
                ProcessBaseline::submitBusinessPresentation,
                ProcessBaseline::maintainRuleTrace,
                ProcessBaseline::traceBaselineRequirements
            /* Team and project */

            render Views::asTreeDiagram;
        }
        view verificationOverview : StandardViewDefinitions::GeneralView {
            doc /* Verification Overview. Read verificationStatus for the available model and rule
               records and the planned vehicle checks. Use reviewOnboardControl for an inspection
               of computer mounting, checkAutonomyDisengagement for a controlled test of authority
               loss, and checkSectorStopPosition as a track-test example. The stop measurements are
               presented in functionsOverview. */
            expose ReviewEvidence::verificationStatus;
            expose ReviewEvidence::reviewOnboardControl;
            expose ReviewEvidence::checkAutonomyDisengagement;
            expose ReviewEvidence::checkSectorStopPosition;
            render Views::asTreeDiagram;
        }
        view subsystemOverview : StandardViewDefinitions::GeneralView {
            doc /* Vehicle Subsystems. Open the six logical parts of vehicleDesign. Use the PerceptionSystem,
               AutonomousControlSystem and VehicleMotionSystem documentation to trace the existing F1 allocations
               and connections from scene estimate to planning, motion commands, steering, traction and braking.
               Use the other part documentation to explain how safety, power and platform fit together. */
            expose LogicalModel::vehicleDesign;
            expose LogicalModel::vehicleDesign::PerceptionSystem;
            expose LogicalModel::vehicleDesign::AutonomousControlSystem;
            expose LogicalModel::vehicleDesign::VehicleMotionSystem;
            expose LogicalModel::vehicleDesign::SafetySystem;
            expose LogicalModel::vehicleDesign::ElectricalEnergySystem;
            expose LogicalModel::vehicleDesign::VehiclePlatform;
            render Views::asTreeDiagram;
        }
        view functionsOverview : StandardViewDefinitions::ActionFlowView {
            doc /* Vehicle Functions and Sector Stop. Start with F1 autonomous driving, F2 authority
               release on hand-device release or a driving intervention, and F3 independent physical
               propulsion isolation. Expand only F1 to follow perceive, plan, commandMotion and
               actOnRoad through the sector stop and resumption. Use the F1 step documentation and
               the exposed SR-ADC-103 and checkSectorStopPosition references for the rule and test. */
            expose FunctionalAnalysis::driveCourse;
            expose FunctionalAnalysis::disengageAutonomy;
            expose FunctionalAnalysis::isolatePropulsionInEmergency;
            expose FunctionalAnalysis::driveCourse::*;
            expose VehicleBaseline::'★ 2027 SR-ADC-103 sectorStop';
            expose ReviewEvidence::checkSectorStopPosition;
            expose FunctionRequirementTrace::stopFunctionTrace;
            expose ReviewEvidence::stopEvidenceTrace;
            render Views::asInterconnectionDiagram;
        }
        view icsOptions : StandardViewDefinitions::GeneralView {
            doc /* Onboard Architecture Alternatives. Compare one shared onboard node for local
               perception and control data with two nodes that separate loads and need a response
               to missing or stale scene data. Open onboardComputeDecision and reviewOnboardControl.
               The central integration reference depends on meeting every processing deadline
               under representative sensor load. A missed deadline reopens the distributed option. */
            expose ICSArchitectures::CentralisedICS;
            expose ICSArchitectures::CentralisedICS::onboardCompute;
            expose ICSArchitectures::DistributedICS;
            expose ICSArchitectures::DistributedICS::perceptionCompute;
            expose ICSArchitectures::DistributedICS::controlCompute;
            expose ICSArchitectures::onboardComputeDecision;
            expose ReviewEvidence::reviewOnboardControl;
            render Views::asTreeDiagram;
        }

        // Supplemental views for questions and supporting detail.
        view blackBox : StandardViewDefinitions::InterconnectionView {
            doc /* For interface detail, open the vehicle boundary and trace the course, driver and
               official interfaces. The Safety Driver is a human actor outside the technical boundary and
               physically sits inside the vehicle during an attempt. */
            expose LogicalModel::ADCContext;
            render Views::asInterconnectionDiagram;
        }
        view attemptOverview : StandardViewDefinitions::GeneralView {
            doc /* From the context, follow one attempt from the start signal through obstacle avoidance,
               sector stops and the finish. Open F1 for the driving loop, F2 for loss of autonomy or F3
               for independent emergency shutdown. */
            expose FunctionalAnalysis::driveCourse;
            expose FunctionalAnalysis::disengageAutonomy;
            expose FunctionalAnalysis::isolatePropulsionInEmergency;
            render Views::asTreeDiagram;
        }
        view driveCourseFlow : StandardViewDefinitions::ActionFlowView {
            doc /* Zoom from the attempt into F1 to see how course cues and feedback become a path,
               motion commands and road motion. Point out the start signal and the current authority input. */
            expose FunctionalAnalysis::driveCourse;
            render Views::asInterconnectionDiagram;
        }
        view disengageAutonomyFlow : StandardViewDefinitions::ActionFlowView {
            doc /* From the attempt, follow F2 from hand-device release or driver input to immediate loss of
               autonomous command authority. Show where the manual path, lamp and organiser contact are affected. */
            expose FunctionalAnalysis::disengageAutonomy;
            render Views::asInterconnectionDiagram;
        }
        view emergencyIsolationFlow : StandardViewDefinitions::ActionFlowView {
            doc /* After F2, follow F3 from an emergency control or open-circuit fault to physical battery
               isolation, unavailable propulsion and cleared autonomous indications. The energy path is independent of the ICS. */
            expose FunctionalAnalysis::isolatePropulsionInEmergency;
            render Views::asInterconnectionDiagram;
        }
        view ruleSources : StandardViewDefinitions::GeneralView {
            doc /* Use the attempt to introduce the sources: 2027 I for the global vehicle baseline, 2027 IV for
               ADC, Poland 2026 II for provisional event inputs and 2025 III for the separate Championship Series. */
            expose ReviewEvidence::chapterI2027;
            expose ReviewEvidence::chapterIV2027;
            expose ReviewEvidence::polandChapterII2026;
            expose ReviewEvidence::chapterIII2025;
            render Views::asTextualNotation;
        }
        view stopRuleTrace : StandardViewDefinitions::GeneralView {
            doc /* Zoom into the starred rule to see what the stop planner and test must account for.
               Follow Chapter IV to SR-ADC-103, F1 and the planned measurement of the stopped vehicle. */
            expose ReviewEvidence::chapterIV2026;
            expose ReviewEvidence::chapterIV2027;
            expose VehicleBaseline::'★ 2027 SR-ADC-103 sectorStop';
            expose FunctionalAnalysis::driveCourse;
            expose ReviewEvidence::checkSectorStopPosition;
            expose ReviewEvidence::stopRuleSource;
            expose FunctionRequirementTrace::stopFunctionTrace;
            expose ReviewEvidence::stopEvidenceTrace;
            render Views::asInterconnectionDiagram;
        }
        view icsReferenceDecision : StandardViewDefinitions::GeneralView {
            doc /* From the options, open the decision record to see why the central node is the integration
               reference and what measurements could reopen the choice. */
            expose ICSArchitectures::onboardComputeDecision;
            expose VehicleBaseline::onboardControl;
            expose FunctionalAnalysis::driveCourse;
            expose ReviewEvidence::reviewOnboardControl;
            expose ReviewEvidence::computeDecisionBasis;
            render Views::asTextualNotation;
        }
        view evidenceAndFeedback : StandardViewDefinitions::GeneralView {
            doc /* Close the decision discussion by checking what evidence exists, agreeing the next
               physical check and capturing corrections to the scenario, interfaces or requirements. */
            expose ReviewEvidence::verificationStatus;
            expose ReviewEvidence::reviewQuestions;
            expose ReviewEvidence::checkSectorStopPosition;
            render Views::asTextualNotation;
        }
        view evidenceDetails : StandardViewDefinitions::GridView {
            doc /* From evidenceAndFeedback, inspect the planned observations for stopping, driver intervention,
               emergency isolation and onboard computing. Return to the feedback view to agree priority and ownership. */
            expose ReviewEvidence::checkSectorStopPosition;
            expose ReviewEvidence::checkAutonomyDisengagement;
            expose ReviewEvidence::checkEmergencyIsolation;
            expose ReviewEvidence::reviewOnboardControl;
            render Views::asElementTable;
        }
        view whiteBox : StandardViewDefinitions::GeneralView {
            doc /* Optional integration detail. From blackBox or an F1-F3 detail, inspect the complete logical
               architecture and its allocated behaviour, then return to the originating review view. */
            expose LogicalModel::'Autonomous Vehicle';
            expose FunctionalAnalysis::driveCourse;
            expose FunctionalAnalysis::disengageAutonomy;
            expose FunctionalAnalysis::isolatePropulsionInEmergency;
        }
        view requirementsBaseline : StandardViewDefinitions::GridView {
            doc /* Consult the complete A6-derived vehicle and process baseline as a table.
               Use stable IDs to find the required detail, then return to requirementsOverview. */
            expose VehicleBaseline::*;
            expose ProcessBaseline::*;
            filter @SysML::RequirementUsage;
            render Views::asElementTable;
        }
        view eventInputs : StandardViewDefinitions::GeneralView {
            doc /* From requirements or feedback, check which event settings are inherited from
               Poland 2026 Chapter II. Confirm them against official Poland 2027 instructions when available. */
            expose VehicleBaseline::eventParameters;
            render Views::asTextualNotation;
        }
    }
}
