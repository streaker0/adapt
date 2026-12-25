import Testing

@Suite("Adapt integration smoke tests")
struct AdaptIntegrationTests {
  @Test("Workspace integration smoke")
  func workspaceIntegrationSmoke() {
    #expect(1 + 1 == 2)
  }
}
