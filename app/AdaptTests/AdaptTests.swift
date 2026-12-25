import Testing

@Suite("Adapt smoke tests")
struct AdaptTests {
  @Test("Infrastructure smoke")
  func infrastructureSmoke() {
    #expect(true)
  }
}
