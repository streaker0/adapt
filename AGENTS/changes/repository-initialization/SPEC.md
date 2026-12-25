# Repository Initialization Change Specification

## Scope

Initialize the repository infrastructure defined by `PRODUCT_SPEC.md` and `docs/ARCHITECTURE.md`.

## Included

- Native iOS application scaffold for iOS 17+.
- Python 3.12+ research workspace.
- Repository documentation and agent instructions.
- Swift and Python dependency management.
- Type checking, formatting and linting.
- Unit, component, integration and XCUITest infrastructure.
- GitHub Actions CI.
- Git ignore rules.
- Minimal smoke tests.

## Excluded

- Product features.
- Progression algorithms or coefficients.
- Scientific datasets or research conclusions.
- Product behavior not present in the approved specification.

## Acceptance Criteria

- The iOS workspace builds for the iOS simulator.
- The iOS smoke tests execute.
- The Python workspace installs with `uv` and runs.
- Python smoke tests execute.
- Formatting, linting and type checks execute successfully.
- Repository commands are documented.
- CI definitions cover macOS iOS and Linux Python verification.
