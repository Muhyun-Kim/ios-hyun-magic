import SwiftUI

struct CardGridView: View {
    let onSelect: (Card) -> Void

    @State private var selectedRank: Rank = .ace
    @State private var selectedSuit: Suit = .spades

    var body: some View {
        VStack(spacing: 40) {
            Spacer()

            HStack(spacing: 0) {
                Picker("문양", selection: $selectedSuit) {
                    ForEach(Suit.allCases, id: \.self) { suit in
                        Text(suit.symbol)
                            .font(.system(size: 36))
                            .foregroundStyle(suit.isRed ? .red : .primary)
                            .tag(suit)
                    }
                }
                .pickerStyle(.wheel)
                .frame(maxWidth: .infinity)

                Picker("숫자", selection: $selectedRank) {
                    ForEach(Rank.allCases, id: \.self) { rank in
                        Text(rank.rawValue)
                            .font(.system(size: 28, weight: .semibold))
                            .tag(rank)
                    }
                }
                .pickerStyle(.wheel)
                .frame(maxWidth: .infinity)
            }

            Button("확인") {
                onSelect(Card(suit: selectedSuit, rank: selectedRank))
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)

            Spacer()
        }
        .navigationTitle("카드를 선택하세요")
    }
}

#Preview {
    NavigationStack {
        CardGridView(onSelect: { _ in })
    }
}
