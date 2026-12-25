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

## Full local verification

```sh
./scripts/verify.sh
```
