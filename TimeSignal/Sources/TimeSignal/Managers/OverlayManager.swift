import SwiftUI
import AppKit

class OverlayManager {
    static let shared = OverlayManager()

    private var overlayWindow: NSWindow?

    private init() {}

    func showOverlay(time: String, style: OverlayStyle) {
        DispatchQueue.main.async { [weak self] in
            self?.createAndShowOverlay(time: time, style: style)
        }
    }

    private func createAndShowOverlay(time: String, style: OverlayStyle) {
        // Close existing overlay
        overlayWindow?.close()

        guard let screen = NSScreen.main else { return }

        let window = NSWindow(
            contentRect: screen.frame,
            styleMask: [.borderless],
            backing: .buffered,
            defer: false
        )

        window.level = .floating
        window.backgroundColor = .clear
        window.isOpaque = false
        window.hasShadow = false
        window.ignoresMouseEvents = true
        window.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]

        let overlayView = OverlayView(time: time, style: style) { [weak self] in
            self?.overlayWindow?.close()
            self?.overlayWindow = nil
        }

        window.contentView = NSHostingView(rootView: overlayView)
        window.makeKeyAndOrderFront(nil)

        overlayWindow = window

        // Auto-dismiss after 3 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 3) { [weak self] in
            self?.overlayWindow?.close()
            self?.overlayWindow = nil
        }
    }
}
