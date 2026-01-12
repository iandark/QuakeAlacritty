import AppKit
import Carbon

@main
final class QuakeAlacrittyMain: NSObject, NSApplicationDelegate {

    private let alacrittyBundleID = "org.alacritty"

    private let hotKeyID: UInt32 = 1
    private let hotKeySignature: OSType = OSType(0x51414C54) // "QALT"
    private let hotKeyKeyCode: UInt32 = UInt32(kVK_ANSI_Grave)
    private let hotKeyModifiers: UInt32 = UInt32(controlKey)

    private var hotKeyRef: EventHotKeyRef?
    private var handlerRef: EventHandlerRef?

    static func main() {
        let app = NSApplication.shared
        let delegate = QuakeAlacrittyMain()
        app.delegate = delegate
        app.setActivationPolicy(.accessory) // + LSUIElement=1 no Info
        app.run()
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        enforceSingleInstance()
        installHotkeyHandler()
        registerHotkey()
    }

    func applicationWillTerminate(_ notification: Notification) {
        if let hotKeyRef { _ = UnregisterEventHotKey(hotKeyRef) }
        if let handlerRef { RemoveEventHandler(handlerRef) }
    }

    private func enforceSingleInstance() {
        guard let myBundleID = Bundle.main.bundleIdentifier else { return }
        if NSRunningApplication.runningApplications(withBundleIdentifier: myBundleID).count > 1 {
            NSApp.terminate(nil)
        }
    }

    private func installHotkeyHandler() {
        var eventSpec = EventTypeSpec(
            eventClass: OSType(kEventClassKeyboard),
            eventKind: UInt32(kEventHotKeyPressed)
        )

        let selfPtr = UnsafeMutableRawPointer(Unmanaged.passUnretained(self).toOpaque())
        let target = GetEventDispatcherTarget()

        InstallEventHandler(
            target,
            { _, eventRef, userData in
                guard let userData else { return noErr }
                let instance = Unmanaged<QuakeAlacrittyMain>.fromOpaque(userData).takeUnretainedValue()

                var hkID = EventHotKeyID()
                let status = GetEventParameter(
                    eventRef,
                    EventParamName(kEventParamDirectObject),
                    EventParamType(typeEventHotKeyID),
                    nil,
                    MemoryLayout<EventHotKeyID>.size,
                    nil,
                    &hkID
                )
                guard status == noErr else { return noErr }

                guard hkID.signature == instance.hotKeySignature, hkID.id == instance.hotKeyID else {
                    return noErr
                }

                instance.toggleAlacritty()
                return noErr
            },
            1,
            &eventSpec,
            selfPtr,
            &handlerRef
        )
    }

    private func registerHotkey() {
        var ref: EventHotKeyRef?
        let hkID = EventHotKeyID(signature: hotKeySignature, id: hotKeyID)
        let target = GetEventDispatcherTarget()

        let status = RegisterEventHotKey(
            hotKeyKeyCode,
            hotKeyModifiers,
            hkID,
            target,
            0,
            &ref
        )

        if status == noErr, let ref {
            hotKeyRef = ref
        } else {
            NSLog("Failed to register hotkey. status=\(status)")

        }
    }

    private func toggleAlacritty() {
        if let running = NSRunningApplication.runningApplications(withBundleIdentifier: alacrittyBundleID).first {
            if running.isActive {
                running.hide()
            } else {
                running.activate(options: [.activateAllWindows])
            }
            return
        }

        guard let appURL = NSWorkspace.shared.urlForApplication(withBundleIdentifier: alacrittyBundleID) else {
            NSLog("Alacritty not found (bundleID=\(alacrittyBundleID))")
            return
        }

        let config = NSWorkspace.OpenConfiguration()
        config.activates = true

        NSWorkspace.shared.openApplication(at: appURL, configuration: config) { _, error in
            if let error { NSLog("Failed to launch Alacritty: \(error)") }
        }
    }
}
