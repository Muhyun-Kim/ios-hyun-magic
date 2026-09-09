import SwiftUI

struct CardSelectRevealView: View {
    @Environment(\.localizationBundle) private var bundle
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = CardSelectRevealViewModel()

    var body: some View {
        NavigationStack {
            content
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button { dismiss() } label: {
                            Text("닫기", bundle: bundle)
                        }
                    }
                }
                .toolbar(viewModel.isSelecting ? .visible : .hidden, for: .navigationBar)
        }
        .statusBarHidden(!viewModel.isSelecting)
    }

    @ViewBuilder
    private var content: some View {
        if let card = viewModel.selectedCard {
            CardRevealView(
                card: card,
                isRevealed: viewModel.isRevealed,
                onTap: { if !viewModel.isRevealed { viewModel.reveal() } }
            )
            .hiddenResetButton(isActive: viewModel.isRevealed) { dismiss() }
        } else {
            CardGridView(onSelect: viewModel.selectCard)
        }
    }
}
