# Agent Instructions

## Required Context

Before beginning any task, read:

1. AGENTS.md
2. PRODUCT_SPEC.md
3. docs/ARCHITECTURE.md
4. docs/MODEL_SPEC.md, when available and relevant.
5. The relevant change SPEC.md and PLAN.md, if applicable.

Inspect the relevant existing code and tests.

## Development Workflow

- Do not implement unspecified product requirements.
- Ask for clarification when requirements are ambiguous.
- Create a change specification before major changes.
- Obtain approval before implementing a change plan.
- Execute only the currently authorized task.
- Keep changes focused and independently verifiable.
- Do not proceed to the next task without approval.

## Engineering Standards

- Use Swift strict concurrency checking.
- Follow existing architectural boundaries.
- Prefer simple, readable implementations.
- Avoid unnecessary abstractions and dependencies.
- Do not perform unrelated refactoring.

## Research

- Document evidence, assumptions and dataset provenance.
- Do not invent scientific rules or coefficients.
- Obtain model specification approval and complete scientific validation before implementing the production progression engine.

## Testing

- Derive tests from approved acceptance criteria.
- Do not weaken or remove tests to make code pass.
- Obtain approval for changes to expected behavior.
- Run relevant tests after every task.
- Run full verification before completing a phase.

## Verification

- Swift type checking/build: `xcodebuild -project app/Adapt.xcodeproj -scheme Adapt -configuration Debug -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 17' build CODE_SIGNING_ALLOWED=NO`
- Swift formatting check: `xcrun swift-format lint --strict --recursive app/Sources app/AdaptTests app/AdaptIntegrationTests app/AdaptUITests`
- Swift formatting: `xcrun swift-format format --in-place --recursive app/Sources app/AdaptTests app/AdaptIntegrationTests app/AdaptUITests`
- Swift unit and integration tests: `xcodebuild -project app/Adapt.xcodeproj -scheme Adapt -configuration Debug -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 17' -parallel-testing-enabled NO test CODE_SIGNING_ALLOWED=NO`
- XCUITest end-to-end tests: included in `xcodebuild ... test` when the `AdaptUITests` target is part of the scheme.
- Swift lint check: `xcrun swift-format lint --strict --recursive app/Sources app/AdaptTests app/AdaptIntegrationTests app/AdaptUITests`
- Full local verification: `./scripts/verify.sh`

## Version Control

- Each implementation phase must be atomic.
- Review changes before committing.
- Do not commit without human approval.
- Never push or merge without authorization.

## Task Completion

Report:
- What changed.
- Files modified.
- Tests and checks executed.
- Actual verification results.
- Outstanding issues.

Update PLAN.md with verified progress.

Modify approved specifications only with human approval.
