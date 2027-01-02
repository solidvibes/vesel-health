import Foundation
import Testing
@testable import VeselCore

struct DaySummaryTests {
    private func lines(calm: LineState, recovery: LineState = .inside, sleep: LineState = .inside) -> DayLines {
        func verdict(_ state: LineState) -> LineVerdict {
            LineVerdict(state: state, explanation: Explanation(method: "test", version: 1, inputs: [], text: ""), normal: .none, scale: nil)
        }
        return DayLines(recovery: verdict(recovery), sleep: verdict(sleep), calm: verdict(calm))
    }

    @Test func stressfulDaySaysTakeItEasy() {
        let summary = DaySummary.make(lines: lines(calm: .above), steps: 8000, dayWord: "Yesterday")
        #expect(summary?.verdict == "Yesterday was a stressful day.")
        #expect(summary?.recommendation == "Take it easy today — your body could use a break.")
    }

    @Test func calmDayWithLowRecoverySaysKeepItLight() {
        let summary = DaySummary.make(lines: lines(calm: .inside, recovery: .below), steps: 8000, dayWord: "Yesterday")
        #expect(summary?.verdict == "Yesterday was a calm day.")
        #expect(summary?.recommendation == "Keep today light — your recovery is still low.")
    }

    @Test func calmDayWithShortSleepSaysEarlierNight() {
        let summary = DaySummary.make(lines: lines(calm: .inside, sleep: .below), steps: 8000, dayWord: "Yesterday")
        #expect(summary?.verdict == "Yesterday was a calm day.")
        #expect(summary?.recommendation == "Aim for bed around your usual time tonight.")
    }

    @Test func calmDayWithLowStepsSaysWalk() {
        let summary = DaySummary.make(lines: lines(calm: .inside), steps: 3000, dayWord: "Yesterday")
        #expect(summary?.verdict == "Yesterday was a calm day.")
        #expect(summary?.recommendation == "You didn't move much — a walk today would be good.")
    }

    @Test func calmDayWithEverythingGoodSaysKeepItUp() {
        let summary = DaySummary.make(lines: lines(calm: .inside), steps: 8000, dayWord: "Yesterday")
        #expect(summary?.verdict == "Yesterday was a calm day.")
        #expect(summary?.recommendation == "Everything looks good — keep it up.")
    }

    @Test func learningCalmGivesNoSummary() {
        let summary = DaySummary.make(lines: lines(calm: .learning(soFar: 3, of: 7)), steps: 8000, dayWord: "Yesterday")
        #expect(summary == nil)
    }

    @Test func noCalmDataGivesNoSummary() {
        let summary = DaySummary.make(lines: lines(calm: .none), steps: 8000, dayWord: "Yesterday")
        #expect(summary == nil)
    }

    @Test func nilStepsSkipsTheActivityRule() {
        let summary = DaySummary.make(lines: lines(calm: .inside), steps: nil, dayWord: "Yesterday")
        #expect(summary?.recommendation == "Everything looks good — keep it up.")
    }

    @Test func stressfulDayWinsOverEverythingElse() {
        let summary = DaySummary.make(lines: lines(calm: .above, recovery: .below, sleep: .below), steps: 100, dayWord: "Yesterday")
        #expect(summary?.recommendation == "Take it easy today — your body could use a break.")
    }
}
