import SwiftUI

struct ProgressView: View {
    @EnvironmentObject var progressViewModel: ProgressViewModel
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            AppTheme.background.ignoresSafeArea()

            VStack(spacing: 16) {
                HStack {
                    Button(action: { dismiss() }) {
                        HStack {
                            Image(systemName: "chevron.left")
                            Text("Back")
                        }
                        .foregroundColor(AppTheme.accent)
                    }
                    Spacer()
                    Text("Progress")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(AppTheme.textPrimary)
                    Spacer()
                    Text("").frame(width: 40)
                }
                .padding(16)
                .background(AppTheme.surface)
                .cornerRadius(8)

                ScrollView {
                    VStack(spacing: 16) {
                        VStack(spacing: 12) {
                            Text("Achievements")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(AppTheme.textPrimary)
                                .frame(maxWidth: .infinity, alignment: .leading)

                            VStack(spacing: 8) {
                                ForEach(Badge.allCases, id: \.self) { badge in
                                    let isUnlocked = progressViewModel.progress.unlockedBadges.contains(badge)
                                    HStack {
                                        Text(badge.icon)
                                            .font(.system(size: 24))
                                            .opacity(isUnlocked ? 1 : 0.3)

                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(badge.rawValue)
                                                .font(.system(size: 14, weight: .semibold))
                                                .foregroundColor(isUnlocked ? AppTheme.textPrimary : AppTheme.textSecondary)

                                            Text(badge.description)
                                                .font(.caption)
                                                .foregroundColor(AppTheme.textSecondary)
                                        }

                                        Spacer()

                                        if isUnlocked {
                                            Image(systemName: "checkmark.circle.fill")
                                                .foregroundColor(AppTheme.correct)
                                        }
                                    }
                                    .padding(12)
                                    .background(isUnlocked ? AppTheme.surfaceLight : AppTheme.surface)
                                    .cornerRadius(8)
                                    .opacity(isUnlocked ? 1 : 0.5)
                                }
                            }
                        }
                        .padding(12)
                        .background(AppTheme.surface)
                        .cornerRadius(8)

                        if !progressViewModel.progress.history.isEmpty {
                            VStack(spacing: 12) {
                                Text("Recent Rounds")
                                    .font(.system(size: 18, weight: .semibold))
                                    .foregroundColor(AppTheme.textPrimary)
                                    .frame(maxWidth: .infinity, alignment: .leading)

                                VStack(spacing: 8) {
                                    ForEach(progressViewModel.progress.history.prefix(10), id: \.id) { result in
                                        RoundHistoryCard(result: result)
                                    }
                                }
                            }
                            .padding(12)
                            .background(AppTheme.surface)
                            .cornerRadius(8)
                        }
                    }
                    .padding(16)
                }
            }
        }
        .navigationBarBackButtonHidden(true)
    }
}

struct RoundHistoryCard: View {
    let result: RoundResult

    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .short
        formatter.timeStyle = .short
        return formatter.string(from: result.date)
    }

    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text(dateString)
                    .font(.caption)
                    .foregroundColor(AppTheme.textSecondary)

                HStack(spacing: 12) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("Score: \(result.score)")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(AppTheme.accent)
                        Text("Accuracy: \(Int(result.accuracy * 100))%")
                            .font(.caption)
                            .foregroundColor(AppTheme.textSecondary)
                    }

                    Spacer()

                    VStack(alignment: .trailing, spacing: 2) {
                        Text("🔥 \(result.maxStreak)")
                            .font(.system(size: 14, weight: .semibold))
                        Text("streak")
                            .font(.caption)
                            .foregroundColor(AppTheme.textSecondary)
                    }
                }
            }

            Spacer()
        }
        .padding(12)
        .background(AppTheme.surfaceLight)
        .cornerRadius(8)
    }
}

#Preview {
    ProgressView()
        .environmentObject(ProgressViewModel())
}
