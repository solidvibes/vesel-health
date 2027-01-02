import Foundation

/// Every number that decides what counts as stress, in one place.
/// Calibrated against Garmin's bands (0–25 resting, 26–50 low, 51–75 medium, 76–100 high) and the owner's
/// feedback that the previous thresholds flagged normal days as high stress too often.
public enum StressThresholds {
    // Cleaning
    public static let minimumIntervalMs = 300
    public static let maximumIntervalMs = 2000
    /// An interval differing from the previous valid one by more than this share is an artefact.
    public static let maximumJump = 0.20

    // Windows
    /// A reading is this much clock time, gathered from every session in it.
    public static let windowSeconds = 180.0
    /// Pairs of neighbouring clean beats a reading needs.
    public static let minimumPairs = 30
    /// Only readings from these local hours count: night readings are sleep, not stress.
    public static let daytimeHours = 6..<22
    /// Exercise: a heart rate above resting + this share of the reserve (max − resting).
    public static let activityReserveShare = 0.4
    /// A heart-rate reading this close to a window decides whether it was exercise.
    public static let activityMarginSeconds = 120.0

    // Baseline
    public static let baselineDays = 14
    /// The median of the previous 14 days' readings: a typical day reads as calm, not as stressed.
    public static let baselinePercentile = 0.5
    public static let floorPercentile = 0.05
    public static let minimumDays = 7
    public static let minimumWindowsPerDay = 10

    // Levels, 0 to 100 — matched to Garmin's bands
    public static let moderateFrom = 51.0
    public static let highFrom = 76.0

    // Minutes and "now"
    public static let longestCountedGap: TimeInterval = 15 * 60
    public static let nowFor: TimeInterval = 30 * 60
    /// The span the long-high-stress alert looks at.
    public static let busiestSpan: TimeInterval = 2 * 3600
    /// The calm line stays inside up to at least this many high-stress minutes, however calm your usual days are.
    public static let calmAllowanceMinutes = 30.0
}
