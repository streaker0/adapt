# Adapt — Product Specification

Version: 0.3 | Status: Draft for product owner approval | 2026-12-24

## 1. Purpose
A privately installed iPhone application for a single intermediate-to-advanced lifter. It provides evidence-informed training recommendations and performance accountability to reduce avoidable stagnation and encourage sustainable progressive overload near muscular failure. It recognizes genuine exercise-specific plateaus and offers interventions. Recommendations are advisory; the user controls actual training. The application cannot verify effort, guarantee safety or guarantee strength gains.

## 2. Product principles
- Assume successful recorded repetitions represent the user's best available effort that day, with working sets intended to approach failure. No RIR/RPE entry required.
- Progression is not synonymous with increasing weight. Select appropriate load, repetition, rest and approved intervention strategies using the exercise knowledge base.
- Learn from finalized performance, not subjective reluctance, calendar adherence or elapsed inactivity. Account for workout context and confidence; avoid overreacting to isolated poor or inaccurate logs.
- Keep logging fast. Preserve historical prescriptions and actual performance separately.
- The user approves the underlying knowledge base and plateau interventions, not every routine recommendation.

## 3. Functional requirements

### Profile and onboarding
- FR-01: Collect age, sex (unspecified permitted), body weight, height and resistance-training experience. Allow manual updates without rewriting history. Use profile attributes only where supported by approved evidence.
- FR-02: Use pounds for external resistance and body weight, feet and inches for height, seconds for duration. No unit preference setting.
- FR-03: Generate provisional initial prescriptions where supported. Do not require a strength test, known working sets or recent training consistency. The user may perform their normal workout and establish a baseline from actual results.

### Programs
- FR-04: Create multiple named programs containing named workout templates, ordered exercises and working set counts. User controls exercise selection and order.
- FR-05: Allow at most one active program; zero is permitted. Park and reactivate programs freely, preserving templates and history. Recalibrate upcoming prescriptions from comparable global exercise performance on activation. Resolve any unfinished session before switching; never silently discard it.
- FR-06: Allow editing and deletion of programs and templates without deleting historical workout or exercise records. Select any workout from the active program. No schedule, rotation, required weekly count or missed-workout logic.

### Exercise identity and knowledge
- FR-07: Search existing exercise identities before creating custom exercises. Recognize aliases where unambiguous. Distinct movement/equipment variants have independent histories; tempo prescriptions remain distinguishable within the underlying exercise history.
- FR-08: Share exercise capacity, progression, plateaus and interventions across programs. Removing an exercise from all programs does not erase its history.
- FR-09: Support barbell, dumbbell, cable, machine, bodyweight, weighted bodyweight, unilateral and timed exercises. Assisted bodyweight and loaded carries are excluded initially.
- FR-10: Record barbell total load including bar, dumbbell load per dumbbell, machine/cable displayed resistance, weighted bodyweight additional load, unilateral resistance and repetitions per side, timed duration in seconds. Bodyweight-only repetitions are not converted into external load. Standard equipment increments form the baseline; no inventory tracking.
- FR-11: Allow unknown exercises to be logged. Use approved comparable exercise knowledge where appropriate; otherwise permit manual logging without fabricating a reliable prescription.
- FR-12: Use a behind-the-scenes, evidence-informed knowledge base approved by the product owner. It informs initial estimates, exercise mechanics, progression suitability, rest, rep boundaries, warm-ups, equipment increments and safety constraints. Personal learning does not rewrite approved knowledge. Updates require approval and preserve historical records.

### Prescriptions and progression
- FR-13: Generate exercise-specific working-set load, repetitions (or duration), and rest. Per-set loads may differ when appropriate. Generate warm-up prescriptions where the knowledge base supports them; exclude warm-up sets from working-set progression calculations.
- FR-14: Recalculate future prescriptions after finalized workouts. Use actual performance, exercise order, preceding workout performance, set context, relevant historical observations and confidence. Permit progression, maintenance or regression. Do not infer regression solely from time away.
- FR-15: Select progression strategies automatically from approved rules. Recognize improvements beyond load, including repetitions and across-set performance. For unilateral exercises, prescribe each side independently while aiming to reduce imbalance.
- FR-16: Keep existing recommendations unchanged during an active workout. New sets or exercises may receive recommendations without recalibrating existing targets from draft performance.
- FR-17: Detect exercise-specific plateaus from comparable performance history. Do not equate unchanged load with stagnation when other meaningful performance improves. Account for changed tempo and workout context. Avoid unjustified aggressive changes or repeated warnings for the same unresolved plateau without new evidence.
- FR-18: After finalization, prompt for detected plateaus. Offer deload, recomp or ignore. Deload establishes a lower working-weight baseline and resumes progression. Recomp allows user-selected set-count or tempo intervention; generate revised sets/reps or sets/reps/tempo according to approved knowledge. Append prescribed eccentric seconds to exercise display name; assume tempo followed. Apply approved recomp across all programs containing the exercise. Preserve previous plateaus and interventions. Ignoring continues ordinary recommendations.

### Workout execution
- FR-19: Show a compact Hevy-inspired logging experience (not copied branding/assets), workout title, elapsed duration, completed sets, previous actual results, recommended values and completion controls. Recommendations are muted editable placeholders, not recorded actuals. On completion, each explicitly entered valid field overrides its recommendation; untouched fields resolve to their original targets. Where no recommendation exists, require actual input for required fields.
- FR-20: Allow editing and unchecking completed sets until final confirmation. Record successful repetitions only. Preserve original recommendation snapshots. Uncompleted sets and drafts are not training observations.
- FR-21: Allow adding/removing sets, skipping, reordering, adding or substituting exercises, and completing exercises out of order. Changes apply to the current session only. Substitutions use their own exercise history. Explicit template edits are separate.
- FR-22: Automatically start prescribed rest countdown after completing a set where rest is prescribed; sound an alarm at expiry. Assume prescribed rest was followed for progression; no manual actual-rest entry or automatic actual-rest measurement. Rest after final set is not required.
- FR-23: Save unfinished workouts and restore after termination, restart or crash. Only one unfinished session at a time.
- FR-24: Finish opens a review/confirmation page. Permit correction before confirmation. Allow incomplete workout finalization; only completed working sets feed progression. Discarded sessions do not contribute. Confirming commits immutable actuals and prescriptions once, recalculates future targets and evaluates plateaus. No individual finalized workout edits or deletions.

### History and analytics
- FR-25: Show complete finalized workout history and exercise-specific history across programs, including original recommendations and actual performance.
- FR-26: Show estimated strength capacity (clearly distinguished from measured lifts), weight/repetition progression, training volume, personal records, and left/right performance. Distinguish personal records and comparisons under different tempo prescriptions. Do not conflate different exercise variants or incompatible resistance conventions.
- FR-27: Show recommended versus actual performance, plateau history, deload/recomp history and subsequent progress. Below-target results must not be labeled insufficient effort. Workout frequency analytics excluded.

### Data ownership and reliability
- FR-28: Core functionality works offline. Data remains local; no accounts, app authentication, external analytics, external backend or device synchronization.
- FR-29: Export and restore a complete local backup including profile, exercise library, programs, finalized workouts, progression state and plateau/intervention history. Preserve data integrity during recovery.
- FR-30: Allow complete application data reset only with explicit confirmation. Preserve history through ordinary program deletion and edits.
- FR-31: Prevent invalid inputs, duplicate finalization, silent data loss and partial program activation. If recommendation generation fails, preserve recorded performance and communicate unavailable/stale recommendations with a retry path. Do not fabricate recommendations when knowledge is unavailable.
- FR-32: Support readable system text sizing and screen-reader access. Keep interaction suitable for quick logging in the gym.

## 4. Core workflows
1. Onboard → create/activate program → define workout templates → receive provisional recommendations.
2. Select any active-program workout → log actual sets using one-tap acceptance or overrides → rest countdown → optionally modify session → finish → review → confirm → update future prescriptions.
3. Finalize workout → detect plateau → choose deload/recomp/ignore → update applicable future prescriptions → retain history.
4. Resolve unfinished session → switch active program → recalibrate from shared exercise history → select workout.
5. Review workout/exercise history and progression analytics; export/restore backup when needed.

## 5. Business rules and invariants
- At most one active program and one unfinished session. Only active programs start workouts.
- Program membership does not own or reset exercise strength history. Activation is not a performance observation.
- Only finalized completed working sets influence performance learning; missing sets are not zero repetitions or failed attempts.
- Existing in-session targets and finalized history remain unchanged. Routine progression cannot change exercise selection or template set count; approved global recomp is the exception for set-count/tempo changes.
- Recommendations are advisory. Actual performance may differ; do not infer motivation or verified near-failure from recorded results.
- Tempo and rest adherence are assumptions, not measured outcomes. Preserve distinction between assumptions, actual observations and estimates.
- No automatic plateau intervention without user selection. Historical plateaus survive subsequent deloads and recomps.
- Confidence and evidence limitations constrain prescriptions. No unsupported scientific coefficients or claims.

## 6. Acceptance criteria
Each scenario is required unless explicitly marked as a separate research gate.

| ID | Given / when | Expected result | Requirements |
|---|---|---|---|
| AC-01 | New user with no training logs completes onboarding | Supported provisional prescriptions available without mandatory baseline test or known working sets | FR-01–03 |
| AC-02 | Actual first workout differs substantially from estimate | Future prescriptions learn from actual performance rather than forcing progression from stale estimate | FR-03,14 |
| AC-03 | Activate a second saved program | At most one active; previous program and history preserved | FR-04–06 |
| AC-04 | Exercise performed in program B then program A resumed | Latest comparable global performance informs new targets | FR-05,08 |
| AC-05 | Remove exercise from all programs and later re-add | Prior performance and plateau history remain available | FR-06,08 |
| AC-06 | Select workouts in arbitrary order | No calendar/rotation restriction | FR-06 |
| AC-07 | Search alias or create distinct equipment variation | Correct identity reused where unambiguous; distinct variants retain separate histories | FR-07 |
| AC-08 | Log unsupported custom exercise | Manual logging works; no fabricated recommendation | FR-11 |
| AC-09 | Log each supported resistance modality | Correct load/duration semantics retained | FR-09–10 |
| AC-10 | Log unequal unilateral results | Both sides preserved; approved model evaluates progression toward balance | FR-15,26 |
| AC-11 | Complete untouched recommended row | Actuals equal original recommendations; draft before check is not performance | FR-19–20 |
| AC-12 | Override only repetitions | Explicit reps and recommended load saved; original target preserved | FR-19 |
| AC-13 | Edit/uncheck completed set before confirmation | Draft changes without model learning | FR-20 |
| AC-14 | Add/remove/reorder/skip/substitute during workout | Session changes allowed; template unchanged; existing prescriptions unchanged | FR-16,21 |
| AC-15 | Complete a set with prescribed rest | Countdown starts and expiry alarm sounds; rest treated as assumed, not measured | FR-22 |
| AC-16 | Exercise requires warm-up under approved rules | Warm-up prescription generated and excluded from working-set learning | FR-13 |
| AC-17 | Finish incomplete workout | Review shown; only confirmed completed working sets contribute | FR-24 |
| AC-18 | Correct logging error on review page | Correction accepted before final confirmation | FR-24 |
| AC-19 | Attempt edit/delete after finalization | Rejected; historical records unchanged | FR-24 |
| AC-20 | Confirm twice | One finalized session and one learning event | FR-31 |
| AC-21 | Terminate app mid-workout and reopen | Unfinished session and recorded sets restored | FR-23 |
| AC-22 | Discard workout | No progression observations committed | FR-24 |
| AC-23 | One anomalous poor workout | No unjustified aggressive regression or automatic plateau | FR-14,17 |
| AC-24 | Same load but improved repetitions | Model recognizes meaningful progression under approved rules | FR-15,17 |
| AC-25 | Repeated comparable stagnation meets approved criteria | Exercise-specific plateau prompt after finalization | FR-17–18 |
| AC-26 | Approve deload | Lower baseline prescribed; prior plateau retained | FR-18 |
| AC-27 | Approve set/tempo recomp | Revised prescriptions across programs; tempo label visible; history preserved | FR-18 |
| AC-28 | Ignore plateau | Normal recommendations continue; no forced intervention | FR-18 |
| AC-29 | Change exercise order or tempo | Context considered; no automatic false regression solely from changed conditions | FR-14,17 |
| AC-30 | Resume exercise after long absence | No regression inferred solely from elapsed time | FR-14 |
| AC-31 | Review history | All approved analytics available; estimates and actuals distinguished | FR-25–27 |
| AC-32 | Use app offline | Core workflows operate without network | FR-28 |
| AC-33 | Export then restore complete backup | Profile, programs, history and progression state recovered consistently | FR-29 |
| AC-34 | Delete program or edit profile | Historical observations preserved | FR-01,06,30 |
| AC-35 | Request complete reset | Explicit confirmation required | FR-30 |
| AC-36 | Invalid input or missing knowledge | Clear error/fallback; no fabricated performance or crash | FR-11,31 |
| AC-37 | Recommendation generation fails after confirmation | Actuals retained; retry possible without duplicate learning | FR-31 |
| AC-38 | Activation fails | Previous active state retained; no partial switch | FR-31 |
| AC-39 | Use system text scaling or screen reader | Core controls remain readable and accessible | FR-32 |

## 7. Explicit non-goals
Voice/Siri; scheduling, rotation, missed-workout handling, fixed program duration or deadlines; automatic program generation or exercise replacement; multiple active programs; separate strength/hypertrophy modes; mandatory RIR/RPE; nutrition/body recomposition; equipment inventory or user-defined increments; measured actual rest; assisted bodyweight and loaded carries; workout frequency analytics; social features, subscriptions, client management, public App Store distribution; external backend, cloud sync, accounts, chatbot, Apple Health, exercise videos, supersets/drop sets and live activities. No post-finalization individual edits/deletions. No fixed timeframe for progression.

## 8. Separate research and validation gate
The product requirements do not select an algorithm or technology stack. Before implementing the progression engine, research and obtain approval for a separate model specification covering legally reusable evidence/datasets, exercise coverage and comparable-exercise mappings, initial estimates and uncertainty, supported modality semantics, equipment rounding, fatigue/order context, near-failure assumptions, rep/rest boundaries, safe progression limits, unilateral balancing, plateau thresholds, deload/recomp rules, and robust handling of noisy observations. Define quantitative acceptance thresholds and validate against simple baselines with held-out or chronological data and synthetic scenarios. Do not claim empirical validity before evaluation. Exact thresholds, coefficients and coverage remain unresolved research decisions, not approved product rules. Target device/OS compatibility and private installation details belong to later engineering review.

## 9. Research decisions

The following decisions govern research execution and provenance. They do not, by themselves, approve progression rules, coefficients or production behavior.

- **CD-01 — Primary exercise source:** Kinetic Place, which builds upon Free Exercise DB.
- **CD-02 — Exercise media:** Exclude exercise images and videos from the initial research and data scope. Use exercise metadata and instructions only; media can be reconsidered later if product scope requires it.
- **CD-03 — Scientific sources:** Use the approved scientific literature as temporary research inputs for developing and validating the progression model; do not treat the papers as permanent application fixtures.
- **CD-04 — Performance datasets:** Reuse the approved performance dataset registry.
- **CD-05 — Data acquisition:** Collect from websites, scientific repositories, publishers, APIs and GitHub.
- **CD-06 — Source confirmation:** Select Kinetic Place as the primary exercise source before extraction. Confirm its current version and attribution requirements; its MIT license permits use without separate explicit approval.
- **CD-07 — Schema derivation:** Use English-language Kinetic Place data only. Retain every available source field and all raw source records until later research demonstrates that a field is unnecessary; do not invent unsupported attributes.
- **CD-08 — Exercise identity:** Treat every canonical exercise as unique. Do not merge exercise histories based on presumed similarity. Any future relationship between exercises must be an explicit, approved research mapping.
- **CD-09 — Registry approval:** Locate approved scientific literature with documented permission for private use, along with the approved performance dataset registry. Document provenance and access requirements before using them.
- **CD-10 — Progression model:** Keep model technology selection open. Progression state must be maintained separately per exercise and account for rapid early improvement through uncertainty/confidence and actual workout history, without imposing an unsupported fixed progression cap.
- **CD-11 — Validation:** Assess empirical accuracy where possible, supplemented by deterministic and synthetic testing.
- **CD-12 — Personal adaptation:** Use actual workout history to refine individual prescriptions.
- **CD-13 — Research execution:** Perform acquisition, extraction, processing and modelling within the repository. Keep Kinetic Place data as exercise knowledge only; it must not be treated as workout performance or progression observations.
- **CD-15 — Literature citation:** Cite temporary research literature in the README and application credits only. The literature is a modelling input, not a permanent runtime knowledge-base fixture.
- **CD-14 — Development workflow:** Use atomic changes with specification, plan, approval, execution, verification and commit.

## 10. Approval and definition of done
This draft requires product owner approval. Release readiness requires the approved functional acceptance criteria, separate scientific validation gate, and successful testing on the intended device. No rejected scope may be silently introduced. Source: workout_app_v0.2(2).spec and subsequent product discovery interview. Where they conflict, the interview supersedes the source (notably voice, scheduling, global progression, rest assumptions, warm-ups, backup, tempo/set interventions and final confirmation). Reliability safeguards and accessibility retained from the source; exact implementation remains deferred.
