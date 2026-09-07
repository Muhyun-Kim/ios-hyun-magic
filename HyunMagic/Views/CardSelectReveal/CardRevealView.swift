import SwiftUI

// MARK: - CardRevealView

private let revealDuration: Double = 3.0
// 베지어 커브 제어점 — (0,0)~(1,1) 범위
// x: 시간축 비율, y: 진행도 비율
// 현재값: 처음 70% 구간을 느리게, 마지막 30%에서 빠르게 완료
private let revealCurveX1: Double = 0.7   // 제어점1 x
private let revealCurveY1: Double = 0.0   // 제어점1 y (낮을수록 초반 더 느림)
private let revealCurveX2: Double = 1.0   // 제어점2 x
private let revealCurveY2: Double = 1.0   // 제어점2 y

struct CardRevealView: View {
    let card: Card
    let isRevealed: Bool
    let onTap: () -> Void

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            Image(card.imageName)
                .resizable()
                .aspectRatio(contentMode: .fit)
                .padding(.horizontal, 24)
                .opacity(isRevealed ? 1 : 0)
                .animation(
                    .timingCurve(revealCurveX1, revealCurveY1, revealCurveX2, revealCurveY2, duration: revealDuration),
                    value: isRevealed
                )
        }
        .contentShape(Rectangle())
        .onTapGesture { onTap() }
    }
}

// MARK: - Preview

#Preview("리빌 전") {
    ZStack {
        Color.black.ignoresSafeArea()
        CardRevealView(card: Card(suit: .spades, rank: .king), isRevealed: false, onTap: {})
    }
}

#Preview("리빌 후 - 숫자 카드") {
    ZStack {
        Color.black.ignoresSafeArea()
        CardRevealView(card: Card(suit: .hearts, rank: .seven), isRevealed: true, onTap: {})
    }
}

#Preview("리빌 후 - 에이스") {
    ZStack {
        Color.black.ignoresSafeArea()
        CardRevealView(card: Card(suit: .diamonds, rank: .ace), isRevealed: true, onTap: {})
    }
}
