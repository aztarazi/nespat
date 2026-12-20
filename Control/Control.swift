import WidgetKit
import SwiftUI
import AppIntents
import IOKit
import AppKit

func sleepDisabled() -> Bool {
    let s = IOServiceGetMatchingService(kIOMainPortDefault, IOServiceMatching("IOPMrootDomain"))
    guard s != 0 else { return false }
    defer { IOObjectRelease(s) }
    let v = IORegistryEntryCreateCFProperty(s, "SleepDisabled" as CFString, kCFAllocatorDefault, 0)?.takeRetainedValue()
    if let b = v as? Bool { return b }
    if let n = v as? Int { return n != 0 }
    return false
}

struct AwakeProvider: ControlValueProvider {
    var previewValue: Bool { false }
    func currentValue() async throws -> Bool { sleepDisabled() }
}

struct SetAwakeIntent: SetValueIntent {
    static var title: LocalizedStringResource = "Keep Awake"
    @Parameter(title: "On") var value: Bool
    func perform() async throws -> some IntentResult {
        if let url = URL(string: value ? "nespat://on" : "nespat://off") {
            NSWorkspace.shared.open(url)
        }
        try? await Task.sleep(nanoseconds: 1_500_000_000)
        return .result()
    }
}

struct AwakeControl: ControlWidget {
    var body: some ControlWidgetConfiguration {
        StaticControlConfiguration(kind: "local.nespat.control", provider: AwakeProvider()) { isOn in
            ControlWidgetToggle("Keep Awake", isOn: isOn, action: SetAwakeIntent()) { on in
                Label(on ? "On" : "Off", systemImage: on ? "cup.and.saucer.fill" : "cup.and.saucer")
            }
        }
        .displayName("Keep Awake")
        .description("Keeps your Mac awake with the lid closed until you switch it off.")
    }
}

@main
struct NeSpatBundle: WidgetBundle {
    var body: some Widget { AwakeControl() }
}
