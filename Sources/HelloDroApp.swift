import SwiftUI
import UIKit

@main
struct HelloDroApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    // Saved on the phone, so the count is still there after closing the app.
    @AppStorage("taps") private var taps = 0

    var body: some View {
        VStack(spacing: 20) {
            Image(systemName: "iphone")
                .font(.system(size: 64))
                .foregroundStyle(.tint)

            Text("Hello Dro!")
                .font(.largeTitle.bold())

            Text("iOS \(UIDevice.current.systemVersion)")
                .foregroundStyle(.secondary)

            Button("Tapped \(taps) times") {
                taps += 1
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .padding()
    }
}
