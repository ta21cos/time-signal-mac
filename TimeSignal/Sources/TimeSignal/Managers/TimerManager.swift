import Foundation
import Combine

class TimerManager: ObservableObject {
    static let shared = TimerManager()

    @Published var nextFireTime: Date?
    @Published var isRunning: Bool = false

    private var timer: Timer?
    private var cancellables = Set<AnyCancellable>()
    private let preferences = Preferences.shared

    private init() {
        // Observe preference changes
        preferences.objectWillChange
            .sink { [weak self] _ in
                self?.reschedule()
            }
            .store(in: &cancellables)
    }

    func start() {
        guard preferences.isEnabled else { return }
        scheduleNextNotification()
        isRunning = true
    }

    func stop() {
        timer?.invalidate()
        timer = nil
        nextFireTime = nil
        isRunning = false
    }

    func reschedule() {
        stop()
        if preferences.isEnabled {
            start()
        }
    }

    private func scheduleNextNotification() {
        let now = Date()
        let calendar = Calendar.current
        let intervalMinutes = preferences.timeInterval.rawValue

        // Calculate next fire time
        let minute = calendar.component(.minute, from: now)
        let second = calendar.component(.second, from: now)

        var minutesToNext: Int
        if intervalMinutes == 60 {
            // Next hour
            minutesToNext = 60 - minute
        } else {
            // Next interval (15 or 30 minutes)
            let currentSlot = minute / intervalMinutes
            let nextSlotMinute = (currentSlot + 1) * intervalMinutes
            if nextSlotMinute >= 60 {
                minutesToNext = 60 - minute
            } else {
                minutesToNext = nextSlotMinute - minute
            }
        }

        // Adjust for seconds
        let secondsToNext = TimeInterval(minutesToNext * 60 - second)

        nextFireTime = now.addingTimeInterval(secondsToNext)

        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: secondsToNext, repeats: false) { [weak self] _ in
            self?.fireNotification()
        }
    }

    private func fireNotification() {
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

        // Schedule next
        scheduleNextNotification()
    }
}
