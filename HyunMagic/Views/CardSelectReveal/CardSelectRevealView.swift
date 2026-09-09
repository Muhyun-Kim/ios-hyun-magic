import SwiftUI

private let resetRequiredTapCount = 2

struct CardSelectRevealView: View {
    @Environment(\.localizationBundle) private var bundle
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = CardSelectRevealViewModel()
    @State private var resetTapCount = 0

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
            .overlay(alignment: .topLeading) {
                if viewModel.isRevealed {
                    Color.clear
                        .frame(width: 80, height: 80)
                        .contentShape(Rectangle())
                        .onTapGesture { handleHiddenResetTap() }
                }
            }
        } else {
            CardGridView(onSelect: viewModel.selectCard)
        }
    }

    private func handleHiddenResetTap() {
        resetTapCount += 1
        if resetTapCount >= resetRequiredTapCount {
            resetTapCount = 0
            dismiss()
        } else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                resetTapCount = 0
            }
        }
    }
}
