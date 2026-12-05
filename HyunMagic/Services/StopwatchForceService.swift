import Foundation

/// 스톱워치 트릭의 강제 값(0.xx초의 xx) 계산 — specs/tricks/03-stopwatch.md "강제 값 생성 규칙"
struct StopwatchForceService {
    /// 스톱워치에 표시할 수 있는 최대값 (0.99초)
    static let maxValue = 99
    /// 더하기에서 쓰는 최소값 (00, 01은 어색해서 제외)
    private static let minAddend = 2
    /// 더하기에서 무작위 분할을 시도하는 횟수
    private static let addAttempts = 200
    /// 곱하기에서 수집할 분할 후보 수 상한
    private static let factorizationLimit = 2000

    // MARK: - 성립 판정

    func availability(of operation: ForceOperation, target: Int?, stops: Int) -> ForceAvailability {
        guard let target, target >= 1, stops >= 1 else { return .unavailable(.noTarget) }

        switch operation {
        case .concatenate:
            let digits = String(target).count
            let maxDigits = stops * 2
            let minDigits = maxDigits - 1
            guard digits == minDigits || digits == maxDigits else {
                return .unavailable(.digitCount(stops: stops, minDigits: minDigits, maxDigits: maxDigits))
            }
            return .available

        case .add:
            let minTarget = Self.minAddend * stops
            let maxTarget = Self.maxValue * stops
            if target < minTarget { return .unavailable(.tooSmall(min: minTarget)) }
            if target > maxTarget { return .unavailable(.tooLarge(max: maxTarget)) }
            return .available

        case .multiply:
            guard hasOnlyUsablePrimeFactors(target) else { return .unavailable(.largePrimeFactor) }
            guard !factorizations(of: target, stops: stops, limit: 1).isEmpty else {
                return .unavailable(.cannotSplit(stops: stops))
            }
            return .available
        }
    }

    // MARK: - 강제 값 생성

    /// 관객이 정지할 때마다 보여줄 xx 값 목록 (정지 순서대로). 불가능하면 nil
    func generateValues(for operation: ForceOperation, target: Int, stops: Int) -> [Int]? {
        guard availability(of: operation, target: target, stops: stops).isAvailable else { return nil }

        switch operation {
        case .concatenate:
            return concatenationValues(target: target, stops: stops)
        case .add:
            return additionValues(target: target, stops: stops).shuffled()
        case .multiply:
            let candidates = factorizations(of: target, stops: stops, limit: Self.factorizationLimit)
            return mostNatural(candidates)?.shuffled()
        }
    }

    // MARK: - 이어 붙이기

    private func concatenationValues(target: Int, stops: Int) -> [Int] {
        let digits = String(target)
        let padded = String(repeating: "0", count: stops * 2 - digits.count) + digits
        let chars = Array(padded)
        return stride(from: 0, to: chars.count, by: 2).compactMap { Int(String(chars[$0..<$0 + 2])) }
    }

    // MARK: - 더하기

    private func additionValues(target: Int, stops: Int) -> [Int] {
        var best: [Int] = []
        var bestScore = Int.max

        for _ in 0..<Self.addAttempts {
            var values: [Int] = []
            var remaining = target
            for left in stride(from: stops, to: 1, by: -1) {
                // 남은 슬롯이 모두 minAddend~maxValue 안에 들어올 수 있도록 범위를 좁힌다
                let low = max(Self.minAddend, remaining - Self.maxValue * (left - 1))
                let high = min(Self.maxValue, remaining - Self.minAddend * (left - 1))
                let value = Int.random(in: low...high)
                values.append(value)
                remaining -= value
            }
            values.append(remaining)

            let score = unnaturalness(of: values)
            if score < bestScore {
                best = values
                bestScore = score
            }
            if score == 0 { break }
        }
        return best
    }

    // MARK: - 곱하기

    /// 97 이하의 소인수로만 이루어져 있는지
    private func hasOnlyUsablePrimeFactors(_ number: Int) -> Bool {
        var remaining = number
        // 작은 수부터 나누므로 합성수는 이미 소인수가 빠져 나누어지지 않는다
        for divisor in 2...Self.maxValue where remaining % divisor == 0 {
            while remaining % divisor == 0 { remaining /= divisor }
        }
        return remaining == 1
    }

    /// target을 2~99의 수 stops개의 곱으로 나누는 모든 방법 (비내림차순, 01은 최대 1번)
    private func factorizations(of target: Int, stops: Int, limit: Int) -> [[Int]] {
        var results: [[Int]] = []
        var current: [Int] = []

        func search(_ remaining: Int, slots: Int, minFactor: Int) {
            guard results.count < limit else { return }
            if slots == 0 {
                if remaining == 1 { results.append(current) }
                return
            }
            // 남은 슬롯을 모두 99로 채워도 부족하면 중단
            var capacity = 1
            for _ in 0..<slots {
                capacity *= Self.maxValue
                if capacity >= remaining { break }
            }
            guard remaining <= capacity else { return }

            let upper = min(Self.maxValue, remaining)
            guard minFactor <= upper else { return }
            for factor in minFactor...upper where remaining % factor == 0 {
                current.append(factor)
                // 1은 비내림차순의 맨 앞에서만 나올 수 있으므로 다음부터는 2 이상 → 01은 최대 1번
                search(remaining / factor, slots: slots - 1, minFactor: factor == 1 ? 2 : factor)
                current.removeLast()
            }
        }

        search(target, slots: stops, minFactor: 1)
        return results
    }

    // MARK: - 자연스러움

    /// 값이 어색해 보이는 정도 (0이 가장 자연스러움)
    private func unnaturalness(of values: [Int]) -> Int {
        let duplicates = values.count - Set(values).count
        let roundNumbers = values.filter { $0 % 10 == 0 }.count
        let ones = values.filter { $0 == 1 }.count
        return duplicates + roundNumbers + ones
    }

    private func mostNatural(_ candidates: [[Int]]) -> [Int]? {
        guard let bestScore = candidates.map(unnaturalness(of:)).min() else { return nil }
        return candidates.filter { unnaturalness(of: $0) == bestScore }.randomElement()
    }
}
