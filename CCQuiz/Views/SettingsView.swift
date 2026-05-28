import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    @Binding var selectedTimePerQuestion: Int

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
                    Text("Settings")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(AppTheme.textPrimary)
                    Spacer()
                    Text("").frame(width: 40)
                }
                .padding(16)
                .background(AppTheme.surface)
                .cornerRadius(8)

                VStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Time Per Question")
                            .font(.system(size: 16, weight: .semibold))
                            .foregroundColor(AppTheme.textPrimary)

                        Text("Choose how many seconds you have to answer each question")
                            .font(.caption)
                            .foregroundColor(AppTheme.textSecondary)
                    }

                    VStack(spacing: 12) {
                        ForEach([15, 30, 45, 60], id: \.self) { time in
                            Button(action: {
                                selectedTimePerQuestion = time
                            }) {
                                HStack {
                                    VStack(alignment: .leading, spacing: 2) {
                                        Text("\(time) seconds")
                                            .font(.system(size: 16, weight: .semibold))
                                            .foregroundColor(AppTheme.textPrimary)

                                        Text(timeDescription(time))
                                            .font(.caption)
                                            .foregroundColor(AppTheme.textSecondary)
                                    }

                                    Spacer()

                                    if selectedTimePerQuestion == time {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundColor(AppTheme.accent)
                                    } else {
                                        Image(systemName: "circle")
                                            .foregroundColor(AppTheme.textSecondary)
                                    }
                                }
                                .padding(12)
                                .background(selectedTimePerQuestion == time ? AppTheme.surfaceLight : AppTheme.surface)
                                .cornerRadius(8)
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(selectedTimePerQuestion == time ? AppTheme.accent : Color.clear, lineWidth: 2)
                                )
                            }
                        }
                    }

                    Spacer()

                    VStack(spacing: 8) {
                        Text("About Claude Code Quiz")
                            .font(.system(size: 14, weight: .semibold))
                            .foregroundColor(AppTheme.textPrimary)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        Text("Test your knowledge of Claude Code features, commands, hooks, agents, and more. Track your progress with gamified scoring, streak multipliers, and achievement badges.")
                            .font(.caption)
                            .foregroundColor(AppTheme.textSecondary)
                            .lineLimit(nil)
                    }
                    .padding(12)
                    .background(AppTheme.surface)
                    .cornerRadius(8)
                }
                .padding(16)

                Spacer()
            }
        }
        .navigationBarBackButtonHidden(true)
    }

    private func timeDescription(_ time: Int) -> String {
        switch time {
        case 15: return "Quick-fire pace"
        case 30: return "Moderate pace (recommended)"
        case 45: return "Relaxed pace"
        case 60: return "Leisurely pace"
        default: return ""
        }
    }
}

#Preview {
    SettingsView(selectedTimePerQuestion: .constant(30))
}
