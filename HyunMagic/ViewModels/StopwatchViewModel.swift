import Foundation
import Observation

/// 시계 앱과 같은 스톱워치. 처음 forcedValues.count 번의 정지에서 0.xx 부분을 강제 값으로 바꾼다.
/// 시간은 부동소수 오차를 피하려고 1/100초(centisecond) 정수로 다룬다.
@Observable
final class StopwatchViewModel {
    private let forcedValues: [Int]

    /// 정지 버튼을 누른 횟수 (리셋과 무관)
    private(set) var stopCount = 0
    /// 마지막 정지 시점까지 누적된 시간 (화면에 표시된 값 그대로)
    private(set) var accumulatedCentis = 0
    /// 실행 중이면 마지막으로 시작한 시각
    private(set) var startDate: Date?
    /// 완료된 랩 시간 (오래된 순)
    private(set) var completedLaps: [Int] = []

    init(forcedValues: [Int]) {
        self.forcedValues = forcedValues
    }

    var isRunning: Bool { startDate != nil }
    var hasStarted: Bool { isRunning || accumulatedCentis > 0 || !completedLaps.isEmpty }

    func elapsedCentis(at date: Date) -> Int {
        guard let startDate else { return accumulatedCentis }
        return accumulatedCentis + max(0, Int(date.timeIntervalSince(startDate) * 100))
    }

    func currentLapCentis(at date: Date) -> Int {
        max(0, elapsedCentis(at: date) - completedLaps.reduce(0, +))
    }

    func start() {
        guard !isRunning else { return }
        startDate = .now
    }

    func stop() {
        guard isRunning else { return }
        let raw = elapsedCentis(at: .now)
        startDate = nil

        if stopCount < forcedValues.count {
            // 분·초는 실제 시간, 0.xx 부분만 강제 값
            accumulatedCentis = raw / 100 * 100 + forcedValues[stopCount]
        } else {
            accumulatedCentis = raw
        }
        stopCount += 1
    }

    func lap() {
        guard isRunning else { return }
        completedLaps.append(currentLapCentis(at: .now))
    }

    func reset() {
        guard !isRunning else { return }
        accumulatedCentis = 0
        completedLaps = []
    }

    /// `분:초.xx` 형식
    static func format(_ centis: Int) -> String {
        let minutes = centis / 6000
        let seconds = centis / 100 % 60
        let hundredths = centis % 100
        return String(format: "%02d:%02d.%02d", minutes, seconds, hundredths)
    }
}
