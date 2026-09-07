import SwiftUI

struct CardSelectRevealView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = CardSelectRevealViewModel()

    var body: some View {
        NavigationStack {
            content
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        Button("닫기") { dismiss() }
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
                onTap: {
                    if viewModel.isRevealed { viewModel.reset() } else { viewModel.reveal() }
                }
            )
        } else {
            CardGridView(onSelect: viewModel.selectCard)
        }
    }
}
