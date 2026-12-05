import Observation

@Observable
final class StopwatchSetupViewModel {
    static let maxDigits = 8
    static let stopRange = 2...10

    /// 목표 숫자 x 입력값 (숫자만, 최대 8자리)
    var targetText = "" {
        didSet {
            let sanitized = String(targetText.filter(\.isASCIIDigit).drop { $0 == "0" }.prefix(Self.maxDigits))
            if sanitized != targetText { targetText = sanitized }
            clearInvalidSelection()
        }
    }

    /// 정지 횟수 y
    var stops = 4 {
        didSet { clearInvalidSelection() }
    }

    var selectedOperation: ForceOperation?

    /// 확인 후 생성된 강제 값. 값이 생기면 스톱워치 화면으로 넘어간다
    private(set) var forcedValues: [Int]?

    private let service = StopwatchForceService()

    var target: Int? { Int(targetText) }

    func availability(of operation: ForceOperation) -> ForceAvailability {
        service.availability(of: operation, target: target, stops: stops)
    }

    var canConfirm: Bool {
        guard let selectedOperation else { return false }
        return availability(of: selectedOperation).isAvailable
    }

    func select(_ operation: ForceOperation) {
        guard availability(of: operation).isAvailable else { return }
        selectedOperation = operation
    }

    func confirm() {
        guard canConfirm, let selectedOperation, let target else { return }
        forcedValues = service.generateValues(for: selectedOperation, target: target, stops: stops)
    }

    private func clearInvalidSelection() {
        if let selectedOperation, !availability(of: selectedOperation).isAvailable {
            self.selectedOperation = nil
        }
    }
}

private extension Character {
    var isASCIIDigit: Bool { isASCII && isNumber }
}
