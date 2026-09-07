import Foundation

enum Suit: String, CaseIterable, Hashable {
    case spades, hearts, diamonds, clubs

    var symbol: String {
        switch self {
        case .spades:   return "♠"
        case .hearts:   return "♥"
        case .diamonds: return "♦"
        case .clubs:    return "♣"
        }
    }

    var isRed: Bool { self == .hearts || self == .diamonds }

    var imageCode: String {
        switch self {
        case .spades:   return "S"
        case .hearts:   return "H"
        case .diamonds: return "D"
        case .clubs:    return "C"
        }
    }
}

enum Rank: String, CaseIterable, Hashable {
    case ace   = "A"
    case two   = "2", three = "3", four  = "4", five  = "5"
    case six   = "6", seven = "7", eight = "8", nine  = "9", ten = "10"
    case jack  = "J", queen = "Q", king  = "K"
}

struct Card: Identifiable, Hashable {
    let suit: Suit
    let rank: Rank

    var id: String { "\(rank.rawValue)\(suit.rawValue)" }

    var imageName: String { "Cards/\(rank.rawValue)\(suit.imageCode)" }

    static let deck: [Card] = Suit.allCases.flatMap { suit in
        Rank.allCases.map { rank in Card(suit: suit, rank: rank) }
    }
}
