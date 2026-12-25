import XCTest

final class AdaptUITests: XCTestCase {
  @MainActor
  func testHomeScreen() throws {
    let app = XCUIApplication()
    app.launch()
    XCTAssertTrue(app.staticTexts["Adapt"].waitForExistence(timeout: 5))
  }
}
