import SwiftUI

struct ConfettiView: View {
    @State private var animate = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private let colors: [Color] = [
        AppColors.darkPink,
        AppColors.lightPink,
        .yellow,
        .mint,
        .purple.opacity(0.5),
        .orange.opacity(0.6)
    ]

    private let particles = (0..<50).map { _ in
        Particle()
    }

    var body: some View {
        GeometryReader { geometry in
            ForEach(particles) { particle in
                RoundedRectangle(cornerRadius: 2)
                    .fill(colors[particle.colorIndex])
                    .frame(width: 6, height: 12)
                    .rotationEffect(
                        .degrees(animate ? particle.rotation + 360 : particle.rotation)
                    )
                    .position(
                        x: geometry.size.width * particle.x,
                        y: animate ? geometry.size.height + 30 : -30
                    )
                    .animation(
                        .easeIn(duration: particle.duration)
                        .delay(particle.delay),
                        value: animate
                    )
            }
        }
        .clipped()
        .allowsHitTesting(false)
        .accessibilityHidden(true)
        .onAppear {
            if !reduceMotion {
                animate = true
            }
        }
    }

    private struct Particle: Identifiable {
        let id = UUID()
        let x = Double.random(in: 0...1)
        let rotation = Double.random(in: 0...360)
        let duration = Double.random(in: 1.5...3)
        let delay = Double.random(in: 0...0.8)
        let colorIndex = Int.random(in: 0..<6)
    }
}
