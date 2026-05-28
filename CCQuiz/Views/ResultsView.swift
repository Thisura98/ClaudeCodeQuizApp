import SwiftUI

struct ResultsView: View {
    @EnvironmentObject var progressViewModel: ProgressViewModel
    @Environment(\.dismiss) var dismiss
    let session: QuizSession

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()

            VStack(spacing: 24) {
                Text("Round Complete!")
                    .font(.system(size: 28, weight: .bold))
                    .foregroundColor(AppTheme.textPrimary)

                VStack(spacing: 16) {
                    ResultStatBox(
                        icon: "🏆",
                        label: "Final Score",
                        value: "\(session.score)"
                    )

                    ResultStatBox(
                        icon: "🎯",
                        label: "Accuracy",
                        value: "\(Int(session.accuracy * 100))%"
                    )

                    ResultStatBox(
                        icon: "🔥",
                        label: "Best Streak",
                        value: "\(session.maxStreak)"
                    )
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("Recent Badges")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(AppTheme.textPrimary)

                    let newBadges = Badge.allCases.filter { badge in
                        progressViewModel.progress.unlockedBadges.contains(badge)
                    }

                    if newBadges.isEmpty {
                        Text("Complete rounds to unlock badges!")
                            .font(.caption)
                            .foregroundColor(AppTheme.textSecondary)
                    } else {
                        VStack(spacing: 8) {
                            ForEach(newBadges, id: \.self) { badge in
                                HStack {
                                    Text(badge.icon)
                                        .font(.system(size: 24))
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text(badge.rawValue)
                                            .font(.system(size: 14, weight: .semibold))
                                            .foregroundColor(AppTheme.textPrimary)
                                        Text(badge.description)
                                            .font(.caption)
                                            .foregroundColor(AppTheme.textSecondary)
                                    }
                                    Spacer()
                                }
                                .padding(12)
                                .background(AppTheme.surface)
                                .cornerRadius(8)
                            }
                        }
                    }
                }
                .padding(12)
                .background(AppTheme.surface)
                .cornerRadius(8)

                Spacer()

                VStack(spacing: 12) {
                    Button(action: {
                        dismiss()
                    }) {
                        Text("Play Again")
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding(12)
                            .background(AppTheme.accent)
                            .foregroundColor(.black)
                            .cornerRadius(8)
                    }

                    Button(action: {
                        dismiss()
                    }) {
                        Text("Back to Home")
                            .font(.system(size: 16, weight: .semibold))
                            .frame(maxWidth: .infinity)
                            .padding(12)
                            .background(AppTheme.surfaceLight)
                            .foregroundColor(AppTheme.textPrimary)
                            .cornerRadius(8)
                    }
                }
            }
            .padding(16)
        }
        .navigationBarBackButtonHidden(true)
    }
}

struct ResultStatBox: View {
    let icon: String
    let label: String
    let value: String

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(icon)
                    .font(.system(size: 24))
                Text(label)
                    .font(.caption)
                    .foregroundColor(AppTheme.textSecondary)
            }

            Spacer()

            Text(value)
                .font(.system(size: 24, weight: .bold))
                .foregroundColor(AppTheme.accent)
        }
        .padding(12)
        .background(AppTheme.surfaceLight)
        .cornerRadius(8)
    }
}

#Preview {
    ResultsView(session: QuizSession(
        questions: questionBank.prefix(20).map { $0 },
        timePerQuestion: 30,
        startTime: Date()
    ))
    .environmentObject(ProgressViewModel())
}
