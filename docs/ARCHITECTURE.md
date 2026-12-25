# Adapt — Architecture

Version: 0.4 | Status: Proposed — awaiting approval

## 1. Architecture

Use a native, offline-first iPhone application. The application has no backend or runtime research dependency.

`PRODUCT_SPEC.md` defines product behavior. This document defines architectural decisions; feature implementation details belong in individual change specifications and plans.

## 2. Technology stack

| Area | Technology |
|---|---|
| iOS | Swift 6, SwiftUI, Swift Observation |
| Persistence | SQLite via GRDB |
| Charts | Swift Charts |
| Progression | Isolated, pure Swift engine |
| Knowledge | Versioned JSON bundled with the app |
| Development | Xcode, Swift Package Manager |
| Deployment | iOS 17+; direct Xcode installation |
| Version control and CI | Private GitHub repository, GitHub Actions |

## 3. Application structure

Use a modular monolith with lightweight MVVM where needed. Separate presentation, workflow coordination, domain logic and infrastructure. Keep business rules and progression calculations independent of SwiftUI, persistence and platform services.

Keep the progression engine independently testable and its approved, versioned knowledge base separate from personal learning data. Use SQLite transactions and constraints to protect integrity, preserve historical observations and prescription snapshots, and retain recorded performance if recommendation generation fails. Use versioned local backup exports and validated restoration.

## 4. Scientific research and validation

Progression research is a development and planning activity, not an application subsystem or required workspace. Agents may use Python or other appropriate tools for specification, experimentation and model validation without introducing permanent project dependencies or a second production implementation.

The progression engine requires a separately approved model specification and scientific validation as defined in `PRODUCT_SPEC.md`. Do not select algorithms, coefficients, thresholds or detailed knowledge schemas prematurely. Production progression processing is implemented in Swift.

Retain research scripts, reference data and validation results when needed to make findings reproducible. Record evidence, assumptions, provenance, licenses and checksums as appropriate; exclude personal data and restricted datasets.

## 5. Verification and CI

Use Swift compiler checks with Swift 6 strict concurrency, swift-format, Swift Testing and XCUITest. Derive tests from approved acceptance criteria; scientific validation is separate from software verification. Validate release behavior on the intended physical iPhone.

Use one GitHub Actions workflow on macOS for application formatting, build and automated tests on pull requests and main-branch changes. CI must not require personal data, restricted datasets or production signing credentials.

## 6. Trade-offs and open decisions

- Native iOS avoids cross-platform overhead but limits device compatibility.
- GRDB offers explicit integrity control at the cost of additional persistence code.
- Local-only storage avoids backend complexity but requires reliable user-managed recovery.
- Bundled JSON makes knowledge versions reproducible but initially requires app updates to distribute new releases.
- Confirm iOS 17+ compatibility with the intended device and Xcode installation arrangements.
- Approve the model specification and scientific validation criteria at the separate research gate.
