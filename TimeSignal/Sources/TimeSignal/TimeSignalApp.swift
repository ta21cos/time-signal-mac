import SwiftUI
import UserNotifications

@main
struct TimeSignalApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    @StateObject private var preferences = Preferences.shared
    @StateObject private var timerManager = TimerManager.shared

    var body: some Scene {
        MenuBarExtra {
            MenuBarView()
                .environmentObject(preferences)
                .environmentObject(timerManager)
        } label: {
            Image(systemName: "bell.fill")
        }
        .menuBarExtraStyle(.window)

        Settings {
            SettingsView()
                .environmentObject(preferences)
        }
    }
}

class AppDelegate: NSObject, NSApplicationDelegate, UNUserNotificationCenterDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        // Request notification permission
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if granted {
                print("Notification permission granted")
            }
        }

        UNUserNotificationCenter.current().delegate = self

        // Start the timer
        TimerManager.shared.start()
    }

    // Show notification even when app is in foreground
    func userNotificationCenter(_ center: UNUserNotificationCenter,
                                willPresent notification: UNNotification,
                                withCompletionHandler completionHandler: @escaping (UNNotificationPresentationOptions) -> Void) {
        completionHandler([.banner, .sound])
    }
}
