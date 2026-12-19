import AppKit
import SwiftUI

final class Focus: NSObject, NSApplicationDelegate, ObservableObject {
    static let icon = NSImage(contentsOf: Bundle.main.url(forResource: "OnePageFocus", withExtension: "icns")!)!
    private let item = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
    private let panel = NSPopover()
    private var hasOpenedPanel = false
    private var script: NSAppleScript?
    private var timer: Timer?
    @Published var hovering = false
    @Published private(set) var active = false
    @Published private(set) var message: String?

    func applicationDidFinishLaunching(_ notification: Notification) {
        let button = item.button!
        button.target = self
        button.action = #selector(handleStatusClick)
        button.sendAction(on: [.leftMouseUp, .rightMouseUp])
        button.imagePosition = .imageLeading
        panel.behavior = .transient
        panel.animates = false
        panel.contentViewController = NSHostingController(rootView: Controls(focus: self))
        updateItem()
        // Wait for the status button to be placed in the menu bar.
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
            if !self.hasOpenedPanel { self.togglePanel() }
        }
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        if !panel.isShown { togglePanel() }
        return true
    }

    @objc private func handleStatusClick() {
        if let event = NSApp.currentEvent, event.type == .rightMouseUp || event.modifierFlags.contains(.control) {
            closePanel()
            let menu = NSMenu()
            menu.addItem(withTitle: "退出一页专注", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
            menu.popUp(positioning: nil, at: NSEvent.mouseLocation, in: nil)
        } else {
            togglePanel()
        }
    }

    private func togglePanel() {
        if panel.isShown {
            closePanel()
        } else if let button = item.button {
            hovering = false
            panel.show(relativeTo: button.bounds, of: button, preferredEdge: .minY)
            hasOpenedPanel = hasOpenedPanel || panel.isShown
        }
    }

    func closePanel() {
        panel.close()
    }

    private func updateItem() {
        item.button?.title = active ? " 专注中" : (message == nil ? " 专注" : " 专注 !")
        item.button?.toolTip = message ?? "一页专注"
        Self.icon.size = NSSize(width: 18, height: 18)
        item.button?.image = Self.icon
    }

    func toggleFocus() {
        // Dismiss before Safari can prompt for permission or return an error.
        closePanel()
        if active {
            stop()
        } else {
            guard let file = Bundle.main.url(forResource: "Focus", withExtension: "applescript"),
                  let source = try? String(contentsOf: file, encoding: .utf8) else {
                stop("缺少专注脚本，请检查应用是否完整。")
                return
            }
            script = NSAppleScript(source: source)
            message = nil
            checkTab()
            guard script != nil else { return }
            active = true
            updateItem()
            timer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
                guard let self else { return }
                let front = NSWorkspace.shared.frontmostApplication?.bundleIdentifier
                if front == "com.apple.Safari" {
                    self.checkTab()
                } else if NSRunningApplication.runningApplications(withBundleIdentifier: "com.apple.Safari").isEmpty {
                    self.stop()
                }
            }
        }
    }

    private func checkTab() {
        var error: NSDictionary?
        let state = script?.executeAndReturnError(&error).stringValue
        switch state {
        case "focused", "restored", "waiting": return
        case "closed": stop(active ? nil : "请先在 Safari 里打开网页。")
        case "unavailable": stop(active ? "标签页发生变化，专注已停止。请重新选择目标页。" : "无法识别当前标签页，请等网页加载完成后重试。")
        default:
            let code = error?[NSAppleScript.errorNumber] as? Int
            stop(code == -1743 ? "请在系统设置 → 隐私与安全性 → 自动化中，允许「一页专注」控制 Safari。" : "暂时无法连接 Safari，请重新选择标签页后再试。")
        }
    }

    private func stop(_ reason: String? = nil) {
        timer?.invalidate()
        timer = nil
        script = nil
        active = false
        message = reason
        updateItem()
    }
}

struct FocusButton: ButtonStyle {
    let highlighted: Bool

    func makeBody(configuration: Configuration) -> some View {
        let highlighted = self.highlighted || configuration.isPressed
        return configuration.label
            .font(.system(size: 14, weight: .medium))
            .foregroundStyle(Color(.sRGB, red: 23/255, green: 40/255, blue: 57/255))
            .frame(maxWidth: .infinity, minHeight: 44)
            .background(highlighted
                ? Color(.sRGB, red: 134/255, green: 180/255, blue: 225/255)
                : Color(.sRGB, red: 185/255, green: 217/255, blue: 245/255), in: Capsule())
            .animation(.easeInOut(duration: 0.15), value: highlighted)
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.easeInOut(duration: 0.08), value: configuration.isPressed)
    }
}

struct Controls: View {
    @ObservedObject var focus: Focus
    var body: some View {
        VStack(alignment: .leading, spacing: 22) {
            HStack(spacing: 10) {
                Image(nsImage: Focus.icon).resizable().frame(width: 36, height: 36)
                Text("一页专注").font(.system(size: 17, weight: .medium))
                Spacer()
                Button(action: focus.closePanel) {
                    Image(systemName: "xmark").font(.system(size: 10, weight: .medium))
                        .frame(width: 24, height: 24).contentShape(Rectangle())
                }
                .buttonStyle(.plain).foregroundStyle(.secondary)
                .keyboardShortcut(.cancelAction)
                .help("收起面板，不退出专注")
                .accessibilityLabel("收起面板")
            }
            if let message = focus.message {
                Text(message).foregroundStyle(.secondary).fixedSize(horizontal: false, vertical: true)
            }
            Button(focus.active ? "结束专注" : "专注当前标签页", action: focus.toggleFocus)
                .buttonStyle(FocusButton(highlighted: focus.active || focus.hovering))
                .onHover { focus.hovering = $0 }
        }
        .frame(width: 260).padding(20)
    }
}

let app = NSApplication.shared
let focus = Focus()
app.delegate = focus
app.run()
