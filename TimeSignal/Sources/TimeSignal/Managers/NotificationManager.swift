import Foundation
import UserNotifications

class NotificationManager {
    static let shared = NotificationManager()

    private init() {}

    func showNativeNotification(time: String) {
        let content = UNMutableNotificationContent()
        content.title = "Time Signal"
        content.body = "It's \(time)"
        content.sound = Preferences.shared.playSoundEnabled ? .default : nil

        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: nil // Show immediately
        )

        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Failed to show notification: \(error)")
            }
        }
    }
}
