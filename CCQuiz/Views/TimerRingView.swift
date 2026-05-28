import SwiftUI

struct TimerRingView: View {
    let timeRemaining: Int
    let totalTime: Int

    var progress: Double {
        guard totalTime > 0 else { return 0 }
        return Double(timeRemaining) / Double(totalTime)
    }

    var color: Color {
        if progress > 0.5 {
            return AppTheme.correct
        } else if progress > 0.25 {
            return AppTheme.streak
        } else {
            return AppTheme.wrong
        }
    }

    var body: some View {
        ZStack {
            Circle()
                .stroke(AppTheme.surface, lineWidth: 8)

            Circle()
                .trim(from: 0, to: progress)
                .stroke(color, style: StrokeStyle(lineWidth: 8, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(.linear, value: timeRemaining)

            VStack(spacing: 4) {
                Text("\(timeRemaining)")
                    .font(.system(size: 48, weight: .bold, design: .monospaced))
                    .foregroundColor(AppTheme.textPrimary)

                Text("seconds")
                    .font(.caption)
                    .foregroundColor(AppTheme.textSecondary)
            }
        }
        .aspectRatio(1, contentMode: .fit)
    }
}

#Preview {
    TimerRingView(timeRemaining: 15, totalTime: 30)
        .padding()
        .background(AppTheme.background)
}
