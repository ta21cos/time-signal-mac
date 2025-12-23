import SwiftUI

struct MenuBarView: View {
    @EnvironmentObject var preferences: Preferences
    @EnvironmentObject var timerManager: TimerManager

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Header
            HStack {
                Image(systemName: "bell.fill")
                    .foregroundColor(.accentColor)
                Text("Time Signal")
                    .font(.headline)
                Spacer()
                Toggle("", isOn: $preferences.isEnabled)
                    .toggleStyle(.switch)
                    .labelsHidden()
                    .onChange(of: preferences.isEnabled) { _, newValue in
                        if newValue {
                            timerManager.start()
                        } else {
                            timerManager.stop()
                        }
                    }
            }

            Divider()

            // Next notification time
            if let nextFire = timerManager.nextFireTime, preferences.isEnabled {
                HStack {
                    Image(systemName: "clock")
                        .foregroundColor(.secondary)
                    Text("Next: \(nextFire, formatter: timeFormatter)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                }
            }

            // Interval picker
            VStack(alignment: .leading, spacing: 4) {
                Text("Interval")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Picker("", selection: $preferences.timeInterval) {
                    ForEach(TimeInterval.allCases) { interval in
                        Text(interval.displayNameJa).tag(interval)
                    }
                }
                .pickerStyle(.segmented)
                .onChange(of: preferences.timeInterval) { _, _ in
                    timerManager.reschedule()
                }
            }

            // Notification type picker
            VStack(alignment: .leading, spacing: 4) {
                Text("Notification Type")
                    .font(.caption)
                    .foregroundColor(.secondary)
                Picker("", selection: $preferences.notificationType) {
                    ForEach(NotificationType.allCases) { type in
                        Text(type.displayNameJa).tag(type)
                    }
                }
                .pickerStyle(.segmented)
            }

            // Overlay style (only show when overlay is enabled)
            if preferences.notificationType != .native {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Overlay Style")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Picker("", selection: $preferences.overlayStyle) {
                        ForEach(OverlayStyle.allCases) { style in
                            Text(style.displayName).tag(style)
                        }
                    }
                    .pickerStyle(.segmented)
                }
            }

            Divider()

            // Test button
            Button(action: testNotification) {
                HStack {
                    Image(systemName: "play.circle")
                    Text("Test Notification")
                }
            }
            .buttonStyle(.plain)

            Divider()

            // Quit button
            Button(action: { NSApplication.shared.terminate(nil) }) {
                HStack {
                    Image(systemName: "power")
                    Text("Quit")
                }
            }
            .buttonStyle(.plain)
            .foregroundColor(.red)
        }
        .padding()
        .frame(width: 280)
    }

    private var timeFormatter: DateFormatter {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter
    }

    private func testNotification() {
        let now = Date()
        let calendar = Calendar.current
        let hour = calendar.component(.hour, from: now)
        let minute = calendar.component(.minute, from: now)
        let timeString = String(format: "%02d:%02d", hour, minute)

        switch preferences.notificationType {
        case .native:
            NotificationManager.shared.showNativeNotification(time: timeString)
        case .overlay:
            OverlayManager.shared.showOverlay(time: timeString, style: preferences.overlayStyle)
        case .both:
            NotificationManager.shared.showNativeNotification(time: timeString)
            OverlayManager.shared.showOverlay(time: timeString, style: preferences.overlayStyle)
        }
    }
}

#Preview {
    MenuBarView()
        .environmentObject(Preferences.shared)
        .environmentObject(TimerManager.shared)
}
