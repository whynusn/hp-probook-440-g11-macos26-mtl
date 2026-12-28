import SwiftUI
import AppKit

final class ProfileModel: ObservableObject {
    @Published var current: PowerProfile = ProfileStore.current
    private var timer: Timer?
    init() {
        timer = Timer.scheduledTimer(withTimeInterval: 2.0, repeats: true) { [weak self] _ in
            let c = ProfileStore.current
            if self?.current != c { self?.current = c }
        }
    }
    func set(_ p: PowerProfile) {
        ProfileStore.set(p)
        current = p
    }
}

@main
struct IntelXePowerApp: App {
    @StateObject private var model = ProfileModel()
    var body: some Scene {
        MenuBarExtra {
            ForEach(PowerProfile.allCases) { p in
                Button {
                    model.set(p)
                } label: {
                    Text((model.current == p ? "✓ " : "   ") + p.title)
                }
            }
            Divider()
            Button("退出 IntelXe Power") { NSApplication.shared.terminate(nil) }
        } label: {
            Image(systemName: model.current.icon)
        }
    }
}
