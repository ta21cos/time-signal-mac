import SwiftUI

struct OverlayView: View {
    let time: String
    let style: OverlayStyle
    let onDismiss: () -> Void

    @State private var isAnimating = false
    @State private var confettiParticles: [ConfettiParticle] = []

    var body: some View {
        ZStack {
            // Background (transparent)
            Color.clear

            switch style {
            case .confetti:
                ConfettiView(isAnimating: $isAnimating, particles: $confettiParticles)
                timeDisplay

            case .clock:
                ClockView(isAnimating: $isAnimating)
                timeDisplay

            case .pulse:
                PulseView(isAnimating: $isAnimating)
                timeDisplay
            }
        }
        .onAppear {
            if style == .confetti {
                generateConfetti()
            }
            withAnimation(.easeOut(duration: 0.5)) {
                isAnimating = true
            }
        }
    }

    private var timeDisplay: some View {
        Text(time)
            .font(.system(size: 120, weight: .bold, design: .rounded))
            .foregroundColor(.white)
            .shadow(color: .black.opacity(0.5), radius: 10, x: 0, y: 5)
            .scaleEffect(isAnimating ? 1.0 : 0.5)
            .opacity(isAnimating ? 1.0 : 0.0)
            .animation(.spring(response: 0.5, dampingFraction: 0.6), value: isAnimating)
    }

    private func generateConfetti() {
        confettiParticles = (0..<100).map { _ in
            ConfettiParticle(
                x: CGFloat.random(in: 0...1),
                y: CGFloat.random(in: -0.2...0),
                color: [Color.red, .blue, .green, .yellow, .purple, .orange, .pink].randomElement()!,
                size: CGFloat.random(in: 8...16),
                rotation: Double.random(in: 0...360),
                speed: Double.random(in: 1...3)
            )
        }
    }
}

struct ConfettiParticle: Identifiable {
    let id = UUID()
    var x: CGFloat
    var y: CGFloat
    let color: Color
    let size: CGFloat
    var rotation: Double
    let speed: Double
}

struct ConfettiView: View {
    @Binding var isAnimating: Bool
    @Binding var particles: [ConfettiParticle]

    var body: some View {
        GeometryReader { geometry in
            ForEach(particles) { particle in
                Rectangle()
                    .fill(particle.color)
                    .frame(width: particle.size, height: particle.size * 0.6)
                    .rotationEffect(.degrees(isAnimating ? particle.rotation + 360 : particle.rotation))
                    .position(
                        x: particle.x * geometry.size.width,
                        y: isAnimating ? geometry.size.height + 50 : particle.y * geometry.size.height
                    )
                    .animation(
                        .easeIn(duration: particle.speed).delay(Double.random(in: 0...0.5)),
                        value: isAnimating
                    )
            }
        }
    }
}

struct ClockView: View {
    @Binding var isAnimating: Bool

    var body: some View {
        Circle()
            .stroke(Color.white.opacity(0.3), lineWidth: 8)
            .frame(width: 300, height: 300)
            .scaleEffect(isAnimating ? 1.2 : 0.8)
            .opacity(isAnimating ? 0.0 : 1.0)
            .animation(.easeOut(duration: 1.5).repeatCount(2, autoreverses: false), value: isAnimating)
    }
}

struct PulseView: View {
    @Binding var isAnimating: Bool

    var body: some View {
        ZStack {
            ForEach(0..<3, id: \.self) { index in
                Circle()
                    .stroke(Color.white.opacity(0.4), lineWidth: 4)
                    .frame(width: 200, height: 200)
                    .scaleEffect(isAnimating ? 2.5 : 1.0)
                    .opacity(isAnimating ? 0.0 : 0.8)
                    .animation(
                        .easeOut(duration: 1.5)
                            .repeatCount(2, autoreverses: false)
                            .delay(Double(index) * 0.3),
                        value: isAnimating
                    )
            }
        }
    }
}

#Preview {
    OverlayView(time: "12:00", style: .confetti, onDismiss: {})
        .frame(width: 800, height: 600)
        .background(Color.black.opacity(0.3))
}
