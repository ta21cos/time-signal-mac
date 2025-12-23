import Foundation
import SwiftUI

enum TimeInterval: Int, CaseIterable, Identifiable {
    case fifteenMinutes = 15
    case thirtyMinutes = 30
    case oneHour = 60

    var id: Int { rawValue }

    var displayName: String {
        switch self {
        case .fifteenMinutes: return "15 minutes"
        case .thirtyMinutes: return "30 minutes"
        case .oneHour: return "1 hour"
        }
    }

    var displayNameJa: String {
        switch self {
        case .fifteenMinutes: return "15分"
        case .thirtyMinutes: return "30分"
        case .oneHour: return "1時間"
        }
    }
}

enum NotificationType: String, CaseIterable, Identifiable {
    case native = "native"
    case overlay = "overlay"
    case both = "both"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .native: return "Native Notification"
        case .overlay: return "Overlay Animation"
        case .both: return "Both"
        }
    }

    var displayNameJa: String {
        switch self {
        case .native: return "ネイティブ通知"
        case .overlay: return "オーバーレイ"
        case .both: return "両方"
        }
    }
}

enum OverlayStyle: String, CaseIterable, Identifiable {
    case confetti = "confetti"
    case clock = "clock"
    case pulse = "pulse"

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .confetti: return "Confetti"
        case .clock: return "Clock"
        case .pulse: return "Pulse"
        }
    }
}

class Preferences: ObservableObject {
    static let shared = Preferences()

    @AppStorage("timeInterval") var timeInterval: TimeInterval = .oneHour
    @AppStorage("notificationType") var notificationType: NotificationType = .native
    @AppStorage("overlayStyle") var overlayStyle: OverlayStyle = .confetti
    @AppStorage("isEnabled") var isEnabled: Bool = true
    @AppStorage("playSoundEnabled") var playSoundEnabled: Bool = true

    private init() {}
}
