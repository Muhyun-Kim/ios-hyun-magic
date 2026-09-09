import SwiftUI

// MARK: - 퇴장 애니메이션 상수
private let dismissAnimationDuration: Double = 3
private let dismissMinScale: Double = 0.05

// MARK: - CardPenetrationView

struct CardPenetrationView: View {
    @Environment(\.localizationBundle) private var bundle
    @Environment(\.dismiss) private var dismiss
    @State private var viewModel = CardPenetrationViewModel()
    @State private var cardScale: Double = 1.0
    @State private var cardOpacity: Double = 1.0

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
        .onShake {
            guard viewModel.phase == .revealed else { return }
            startDismissAnimation()
        }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.phase {
        case .selecting:
            CardGridView(onSelect: viewModel.selectCard)

        case .waiting:
            Color.black.ignoresSafeArea()
                .contentShape(Rectangle())
                .onTapGesture { viewModel.reveal() }

        case .revealed:
            revealedContent

        case .dismissed:
            Color.black.ignoresSafeArea()
                .hiddenResetButton { dismiss() }
        }
    }

    private var revealedContent: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            if let card = viewModel.selectedCard {
                Image(card.imageName)
                    .resizable()
                    .aspectRatio(contentMode: .fit)
                    .padding(.horizontal, 24)
                    .scaleEffect(cardScale)
                    .opacity(cardOpacity)
            }
        }
        .hiddenResetButton(isActive: false, onReset: {})
    }

    private func startDismissAnimation() {
        withAnimation(.easeIn(duration: dismissAnimationDuration)) {
            cardScale = dismissMinScale
            cardOpacity = 0
        }
        DispatchQueue.main.asyncAfter(deadline: .now() + dismissAnimationDuration) {
            viewModel.dismiss()
            cardScale = 1.0
            cardOpacity = 1.0
        }
    }
}
