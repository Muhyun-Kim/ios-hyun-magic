import SwiftUI

struct CardGridView: View {
    let onSelect: (Card) -> Void

    @Environment(\.localizationBundle) private var bundle
    @State private var selectedRank: Rank = .ace
    @State private var selectedSuit: Suit = .spades

    var body: some View {
        VStack(spacing: 40) {
            Spacer()

            HStack(spacing: 0) {
                Picker(selection: $selectedSuit) {
                    ForEach(Suit.allCases, id: \.self) { suit in
                        Text(suit.symbol)
                            .font(.system(size: 36))
                            .foregroundStyle(suit.isRed ? .red : .primary)
                            .tag(suit)
                    }
                } label: {
                    Text("문양", bundle: bundle)
                }
                .pickerStyle(.wheel)
                .frame(maxWidth: .infinity)

                Picker(selection: $selectedRank) {
                    ForEach(Rank.allCases, id: \.self) { rank in
                        Text(rank.rawValue)
                            .font(.system(size: 28, weight: .semibold))
                            .tag(rank)
                    }
                } label: {
                    Text("숫자", bundle: bundle)
                }
                .pickerStyle(.wheel)
                .frame(maxWidth: .infinity)
            }

            Button {
                onSelect(Card(suit: selectedSuit, rank: selectedRank))
            } label: {
                Text("확인", bundle: bundle)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)

            Spacer()
        }
        .navigationTitle(Text("카드를 선택하세요", bundle: bundle))
    }
}

#Preview {
    NavigationStack {
        CardGridView(onSelect: { _ in })
    }
}
