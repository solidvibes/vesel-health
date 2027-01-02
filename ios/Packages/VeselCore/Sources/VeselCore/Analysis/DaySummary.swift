import Foundation

/// A past day's verdict and one thing to do next, in the style of Garmin's end-of-day summary.
/// Worked out on read from the day's lines and steps, never stored (`daySummary`, version 1).
public struct DaySummary: Sendable, Equatable {
    public static let method = "daySummary"
    public static let version = 1

    /// "Yesterday was a calm day." / "Yesterday was a stressful day."
    public var verdict: String
    /// One thing to do next, picked by a fixed rule table.
    public var recommendation: String
    public var explanation: Explanation

    /// Steps below this count as a low-activity day.
    public static let lowActivitySteps = 5000

    /// The summary for a past day. Nil while any line the verdict needs is still learning or has no data.
    /// `dayWord` is "Yesterday" on Today, or the day's own word on a past day's page.
    public static func make(lines: DayLines, steps: Int?, dayWord: String) -> DaySummary? {
        let calm = lines.calm.state
        guard calm == .inside || calm == .above else { return nil }

        let stressful = calm == .above
        let verdict = stressful
            ? "\(dayWord) was a stressful day."
            : "\(dayWord) was a calm day."

        var rule = 0
        var recommendation = ""
        var reason = ""

        if stressful {
            rule = 1
            recommendation = "Take it easy today — your body could use a break."
            reason = "The day's high-stress minutes were above the usual allowance, so the recommendation is to take it easy."
        } else if lines.recovery.state == .below {
            rule = 2
            recommendation = "Keep today light — your recovery is still low."
            reason = "Recovery is below the normal, so the recommendation is to keep the day light."
        } else if lines.sleep.state == .below {
            rule = 3
            recommendation = "Aim for bed around your usual time tonight."
            reason = "Sleep was shorter than usual, so the recommendation is an earlier night."
        } else if let steps, steps < lowActivitySteps {
            rule = 4
            recommendation = "You didn't move much — a walk today would be good."
            reason = "Steps were under \(lowActivitySteps), so the recommendation is to move more today."
        } else {
            rule = 5
            recommendation = "Everything looks good — keep it up."
            reason = "Every line is inside its normal and activity was not low, so the recommendation is to keep going."
        }

        let inputs: [Explanation.Input] = [
            .init(name: "rule", value: Double(rule), unit: "of 5"),
            .init(name: "calmAbove", value: stressful ? 1 : 0, unit: "0 or 1"),
            .init(name: "recoveryBelow", value: lines.recovery.state == .below ? 1 : 0, unit: "0 or 1"),
            .init(name: "sleepBelow", value: lines.sleep.state == .below ? 1 : 0, unit: "0 or 1"),
            .init(name: "steps", value: Double(steps ?? -1), unit: "steps"),
        ]

        return DaySummary(
            verdict: verdict,
            recommendation: recommendation,
            explanation: Explanation(method: method, version: version, inputs: inputs, text: reason)
        )
    }
}
