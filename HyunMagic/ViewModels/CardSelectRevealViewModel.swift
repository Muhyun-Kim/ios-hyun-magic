import Observation

@Observable
final class CardSelectRevealViewModel {
    var selectedCard: Card? = nil
    var isRevealed: Bool = false

    var isSelecting: Bool { selectedCard == nil }

    func selectCard(_ card: Card) {
        selectedCard = card
        isRevealed = false
    }

    func reveal() {
        isRevealed = true
    }

    func reset() {
        selectedCard = nil
        isRevealed = false
    }
}
