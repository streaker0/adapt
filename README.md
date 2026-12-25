# Adapt

Adapt is an offline-first iPhone training application. This repository currently contains
infrastructure initialization only. Product features and the progression engine are intentionally
not implemented.

## Repository layout

- `app/`: native iOS application and test targets
- `knowledge/`: reserved for approved, versioned knowledge artifacts
- `docs/`: architecture and repository documentation
- `AGENTS/changes/`: change specifications and implementation plans
- `.github/workflows/`: iOS application continuous integration

## Prerequisites

- macOS with Xcode 26.3 or newer
- iOS 26.3 simulator runtime, or a compatible simulator runtime

## iOS development

Open the project:

```sh
open app/Adapt.xcodeproj
```

Resolve dependencies and build:

```sh
xcodebuild -project app/Adapt.xcodeproj -scheme Adapt -configuration Debug \
  -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 17' \
  build CODE_SIGNING_ALLOWED=NO
```

Run unit, component, integration and XCUITest smoke tests:

```sh
xcodebuild -project app/Adapt.xcodeproj -scheme Adapt -configuration Debug \
  -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 17' \
  -parallel-testing-enabled NO test CODE_SIGNING_ALLOWED=NO
```

The first test run on a simulator can take a few minutes while CoreSimulator
installs and initializes the app and XCTest runner. Subsequent serial runs are
faster; the full smoke suite completed in about 45 seconds on the initialized
simulator during repository verification.

Format Swift sources:

```sh
xcrun swift-format format --in-place --recursive app/Sources app/AdaptTests app/AdaptIntegrationTests app/AdaptUITests
```

Check Swift formatting and lint:

```sh
xcrun swift-format lint --strict --recursive app/Sources app/AdaptTests app/AdaptIntegrationTests app/AdaptUITests
```

## Progression research

Scientific research is a development and planning activity; no dedicated language runtime or
research workspace is required. Agents may use appropriate tools during research, experimentation
and model validation. Retain scripts, reference data and validation results when needed for
reproducibility.

Before implementing production progression processing in Swift, obtain approval for the separate
model specification and complete scientific validation as required by `PRODUCT_SPEC.md`. Do not
invent scientific rules, coefficients or claims.

### Approved research references

The following references are approved temporary inputs for private progression-model research.
They are not permanent runtime knowledge-base fixtures. Citations are maintained here and in
application credits; any retained source record must still preserve the applicable license terms.

- [Dose–Response Relationships of Resistance Training in Healthy Old Adults: A Systematic Review and Meta-Analysis](https://pmc.ncbi.nlm.nih.gov/articles/PMC4656698/) — Creative Commons Attribution 4.0 International (CC BY 4.0).
- [Equal-Volume Strength Training With Different Training Frequencies Induces Similar Muscle Hypertrophy and Strength Improvement in Trained Participants](https://pmc.ncbi.nlm.nih.gov/articles/PMC8766679/) — Creative Commons Attribution 4.0 International (CC BY 4.0).
- [Loading Recommendations for Muscle Strength, Hypertrophy, and Local Endurance: A Re-Examination of the Repetition Continuum](https://doi.org/10.3390/sports9020032) — Creative Commons Attribution 4.0 International (CC BY 4.0).
- [Resistance Training Load Effects on Muscle Hypertrophy and Strength Gain: Systematic Review and Network Meta-analysis](https://doi.org/10.1249/MSS.0000000000002585) — Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International (CC BY-NC-ND 4.0).
- [American College of Sports Medicine position stand: Progression models in resistance training for healthy adults](https://pubmed.ncbi.nlm.nih.gov/19204579/) — official PubMed metadata and abstract retained; full text is publisher-controlled.
- [American College of Sports Medicine Position Stand: Resistance Training Prescription for Muscle Function, Hypertrophy, and Physical Performance in Healthy Adults: An Overview of Reviews](https://pmc.ncbi.nlm.nih.gov/articles/PMC12965823/) — Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International (CC BY-NC-ND 4.0).
- [Influence of Resistance Training Proximity-to-Failure on Skeletal Muscle Hypertrophy: A Systematic Review with Meta-analysis](https://pmc.ncbi.nlm.nih.gov/articles/PMC9935748/) — Creative Commons Attribution 4.0 International (CC BY 4.0).
- [Test–Retest Reliability of the One-Repetition Maximum (1RM) Strength Assessment: a Systematic Review](https://pmc.ncbi.nlm.nih.gov/articles/PMC7367986/) — Creative Commons Attribution 4.0 International (CC BY 4.0).
- [Maximizing Muscle Hypertrophy: A Systematic Review of Advanced Resistance Training Techniques and Methods](https://pmc.ncbi.nlm.nih.gov/articles/PMC6950543/) — Creative Commons Attribution 4.0 International (CC BY 4.0).
- [Integrating Deloading into Strength and Physique Sports Training Programmes: An International Delphi Consensus Approach](https://doi.org/10.1186/s40798-023-00633-0) — Creative Commons Attribution 4.0 International (CC BY 4.0).
- [The Effect of Load and Volume Autoregulation on Muscular Strength and Hypertrophy: A Systematic Review and Meta-Analysis](https://doi.org/10.1186/s40798-021-00404-9) — Creative Commons Attribution 4.0 International (CC BY 4.0).
- [Exploring the Dose-Response Relationship Between Estimated Resistance Training Proximity to Failure, Strength Gain, and Muscle Hypertrophy: A Series of Meta-Regressions](https://rke.abertay.ac.uk/ws/portalfiles/portal/82342882/Jukic_ExploringTheDose-ResponseRelationship_Accepted_2024.pdf) — accepted manuscript; licence requires confirmation before redistribution or commercial use.
- [Body Recomposition: Can Trained Individuals Build Muscle and Lose Fat at the Same Time?](https://doi.org/10.1519/SSC.0000000000000584) — publisher-controlled full text; Crossref metadata retained.
- [Effects of Periodization on Strength and Muscle Hypertrophy in Volume-Equated Resistance Training Programs: A Systematic Review and Meta-analysis](https://pubmed.ncbi.nlm.nih.gov/35044672/) — official PubMed metadata and abstract retained; full text is publisher-controlled.
- [The Importance of Recovery in Resistance Training Microcycle Construction](https://pubmed.ncbi.nlm.nih.gov/38689583/) — official PubMed metadata and abstract retained; full text is publisher-controlled.
- [Towards an improved understanding of proximity-to-failure in resistance training and its influence on skeletal muscle hypertrophy, neuromuscular fatigue, muscle damage, and perceived discomfort: A scoping review](https://pubmed.ncbi.nlm.nih.gov/35658845/) — official PubMed metadata and abstract retained; full text is publisher-controlled.
- [Effect of Progressive Calisthenic Push-up Training on Muscle Strength and Thickness](https://pubmed.ncbi.nlm.nih.gov/29466268/) — official PubMed metadata and abstract retained; full text is publisher-controlled.
- [Effects of training with elastic resistance versus conventional resistance on muscular strength: A systematic review and meta-analysis](https://pubmed.ncbi.nlm.nih.gov/30815258/) — official PubMed metadata and abstract retained; full text is publisher-controlled.
- [Effects of subjective and objective autoregulation methods for intensity and volume on enhancing maximal strength during resistance-training interventions: a systematic review](https://pubmed.ncbi.nlm.nih.gov/33520457/) — Creative Commons Attribution 4.0 metadata/source record; retained Europe PMC metadata snapshot.
- [Accuracy in Predicting Repetitions to Task Failure in Resistance Exercise: A Scoping Review and Exploratory Meta-analysis](https://pubmed.ncbi.nlm.nih.gov/34542869/) — official Europe PMC metadata retained; full text is publisher-controlled.
- [Energy deficiency impairs resistance training gains in lean mass but not strength: A meta-analysis and meta-regression](https://pubmed.ncbi.nlm.nih.gov/34623696/) — official Europe PMC metadata retained; full text is publisher-controlled.
- [Cross-Validation of Equations for Estimating 1 Repetition Maximum From Repetitions to Failure for the Bench Press and Leg Extension](https://pubmed.ncbi.nlm.nih.gov/39495260/) — official Europe PMC metadata retained; full text is publisher-controlled.
- [Isometric training and long-term adaptations: Effects of muscle length, intensity, and intent: A systematic review](https://pubmed.ncbi.nlm.nih.gov/30580468/) — official Europe PMC metadata retained; full text is publisher-controlled.

## Full local verification

```sh
./scripts/verify.sh
```
