import Observation

@Observable
final class CardPenetrationViewModel {
    enum Phase {
        case selecting   // 카드 선택
        case waiting     // 대기 (마술사가 실물 카드를 화면에 겹치는 시간)
        case revealed    // 카드 리빌됨
        case dismissed   // 카드 퇴장 완료 (검은 화면)
    }

    var selectedCard: Card? = nil
    var phase: Phase = .selecting

    var isSelecting: Bool { phase == .selecting }

    func selectCard(_ card: Card) {
        selectedCard = card
        phase = .waiting
    }

    func reveal() {
        guard phase == .waiting else { return }
        phase = .revealed
    }

    func dismiss() {
        guard phase == .revealed else { return }
        phase = .dismissed
    }
}
