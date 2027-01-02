import SwiftUI
import VeselCore

/// Yesterday's verdict and one recommendation, shown on Today in the morning.
struct DaySummaryCard: View {
    let summary: DaySummary

    var body: some View {
        GlassCard {
            VStack(alignment: .leading, spacing: Theme.Spacing.s8) {
                Text(summary.verdict)
                    .font(Theme.Typography.heading)
                    .foregroundStyle(Theme.Palette.text)
                    .fixedSize(horizontal: false, vertical: true)
                Text(summary.recommendation)
                    .font(Theme.Typography.body)
                    .foregroundStyle(Theme.Palette.mutedText)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
    }
}
