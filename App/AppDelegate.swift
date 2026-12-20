import AppKit
import ServiceManagement
import WidgetKit

final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        try? SMAppService.mainApp.register()
    }

    func application(_ application: NSApplication, open urls: [URL]) {
        for url in urls where url.scheme == "nespat" {
            switch url.host {
            case "on": setAwake(true)
            case "off": setAwake(false)
            default: break
            }
        }
    }

    func setAwake(_ on: Bool) {
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/sudo")
        p.arguments = ["-n", "/usr/bin/pmset", "-a", "disablesleep", on ? "1" : "0"]
        try? p.run()
        p.waitUntilExit()
        WidgetCenter.shared.reloadAllTimelines()
        if #available(macOS 26.0, *) { ControlCenter.shared.reloadAllControls() }
    }
}
