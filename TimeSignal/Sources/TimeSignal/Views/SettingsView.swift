import SwiftUI

struct SettingsView: View {
    @EnvironmentObject var preferences: Preferences

    var body: some View {
        Form {
            Section {
                Toggle("Enable Time Signal", isOn: $preferences.isEnabled)

                Picker("Interval", selection: $preferences.timeInterval) {
                    ForEach(TimeInterval.allCases) { interval in
                        Text(interval.displayName).tag(interval)
                    }
                }

                Picker("Notification Type", selection: $preferences.notificationType) {
                    ForEach(NotificationType.allCases) { type in
                        Text(type.displayName).tag(type)
                    }
                }

                if preferences.notificationType != .native {
                    Picker("Overlay Style", selection: $preferences.overlayStyle) {
                        ForEach(OverlayStyle.allCases) { style in
                            Text(style.displayName).tag(style)
                        }
                    }
                }

                Toggle("Play Sound", isOn: $preferences.playSoundEnabled)
            }
        }
        .formStyle(.grouped)
        .frame(width: 400, height: 250)
    }
}

#Preview {
    SettingsView()
        .environmentObject(Preferences.shared)
}
