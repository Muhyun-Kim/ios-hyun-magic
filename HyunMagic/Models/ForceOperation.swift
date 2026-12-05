import Foundation

/// 스톱워치 트릭에서 관객이 xx 값들을 조합하는 방법
enum ForceOperation: CaseIterable, Hashable {
    case concatenate   // 이어 붙이기
    case add           // 더하기
    case multiply      // 곱하기
}

/// 연산이 불가능한 이유
enum ForceUnavailableReason: Equatable {
    case noTarget
    case digitCount(stops: Int, minDigits: Int, maxDigits: Int)
    case tooSmall(min: Int)
    case tooLarge(max: Int)
    case largePrimeFactor
    case cannotSplit(stops: Int)
}

enum ForceAvailability: Equatable {
    case available
    case unavailable(ForceUnavailableReason)

    var isAvailable: Bool { self == .available }
}
