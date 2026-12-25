#!/bin/sh
set -eu

xcrun swift-format lint --strict --recursive app/Sources app/AdaptTests app/AdaptIntegrationTests app/AdaptUITests
xcodebuild -project app/Adapt.xcodeproj -scheme Adapt -configuration Debug \
  -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 17' \
  build CODE_SIGNING_ALLOWED=NO
xcodebuild -project app/Adapt.xcodeproj -scheme Adapt -configuration Debug \
  -sdk iphonesimulator -destination 'platform=iOS Simulator,name=iPhone 17' \
  -parallel-testing-enabled NO test CODE_SIGNING_ALLOWED=NO
