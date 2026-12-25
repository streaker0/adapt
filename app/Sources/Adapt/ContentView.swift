import SwiftUI

struct ContentView: View {
  var body: some View {
    VStack(spacing: 12) {
      Text("Adapt")
        .font(.title)
      Text("Infrastructure ready")
        .foregroundStyle(.secondary)
    }
    .padding()
    .accessibilityIdentifier("adapt-home")
  }
}
