import WidgetKit
import SwiftUI
import AppIntents

struct SetCoolIntent: SetValueIntent {
    static var title: LocalizedStringResource = "Cool 模式"
    @Parameter(title: "开启")
    var value: Bool
    init() {}
    init(value: Bool) { self.value = value }
    func perform() async throws -> some IntentResult {
        ProfileStore.set(value ? .cool : .balanced)
        ControlCenter.shared.reloadControls(ofKind: "com.whynusn.intelxepower.cool")
        return .result()
    }
}

struct CoolValueProvider: ControlValueProvider {
    var previewValue: Bool { true }
    func currentValue() async throws -> Bool { ProfileStore.current == .cool }
}

struct CoolControl: ControlWidget {
    var body: some ControlWidgetConfiguration {
        StaticControlConfiguration(kind: "com.whynusn.intelxepower.cool", provider: CoolValueProvider()) { isOn in
            ControlWidgetToggle(isOn: isOn, action: SetCoolIntent()) {
                Label("Cool 模式", systemImage: "snowflake")
            } valueLabel: { on in
                Text(on ? "Cool" : "Balanced")
            }
        }
        .displayName("Cool 模式")
        .description("IntelXe 电源档位：开 = cool，关 = balanced")
    }
}

@main
struct IntelXePowerWidgets: WidgetBundle {
    var body: some Widget {
        CoolControl()
    }
}
