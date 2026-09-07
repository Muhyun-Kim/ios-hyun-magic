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

            RealisticCardView(card: card)
                .aspectRatio(5 / 7, contentMode: .fit)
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

// MARK: - RealisticCardView

private struct RealisticCardView: View {
    let card: Card

    private var suitColor: Color { card.suit.isRed ? .red : .black }

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height

            ZStack {
                RoundedRectangle(cornerRadius: w * 0.06)
                    .fill(Color.white)
                RoundedRectangle(cornerRadius: w * 0.06)
                    .stroke(Color.gray.opacity(0.25), lineWidth: 1)

                VStack(spacing: 0) {
                    HStack {
                        cornerIndex(w: w)
                        Spacer()
                    }
                    .padding(.leading, w * 0.08)
                    .padding(.top, h * 0.025)

                    Spacer(minLength: 0)

                    centerContent(w: w, h: h)

                    Spacer(minLength: 0)

                    HStack {
                        Spacer()
                        cornerIndex(w: w)
                            .rotationEffect(.degrees(180))
                    }
                    .padding(.trailing, w * 0.08)
                    .padding(.bottom, h * 0.025)
                }
            }
        }
    }

    private func cornerIndex(w: CGFloat) -> some View {
        VStack(alignment: .center, spacing: -1) {
            Text(card.rank.rawValue)
                .font(.system(size: w * 0.13, weight: .bold))
            Text(card.suit.symbol)
                .font(.system(size: w * 0.115))
        }
        .foregroundStyle(suitColor)
    }

    @ViewBuilder
    private func centerContent(w: CGFloat, h: CGFloat) -> some View {
        switch card.rank {
        case .ace:
            Text(card.suit.symbol)
                .font(.system(size: w * 0.44))
                .foregroundStyle(suitColor)

        case .jack, .queen, .king:
            FaceCardCenter(card: card, cardWidth: w)
                .frame(width: w * 0.72, height: h * 0.52)

        default:
            PipLayoutView(card: card)
                .frame(width: w * 0.85, height: h * 0.64)
        }
    }
}

// MARK: - PipLayoutView

private struct PipLayoutView: View {
    let card: Card

    struct PipPos {
        let x, y: CGFloat
        let inverted: Bool
        init(_ x: CGFloat, _ y: CGFloat, inverted: Bool = false) {
            self.x = x; self.y = y; self.inverted = inverted
        }
    }

    var pipPositions: [PipPos] {
        let l: CGFloat = 0.28
        let c: CGFloat = 0.50
        let r: CGFloat = 0.72

        switch card.rank {
        case .two:
            return [
                PipPos(c, 0.18),
                PipPos(c, 0.82, inverted: true)
            ]
        case .three:
            return [
                PipPos(c, 0.18),
                PipPos(c, 0.50),
                PipPos(c, 0.82, inverted: true)
            ]
        case .four:
            return [
                PipPos(l, 0.22), PipPos(r, 0.22),
                PipPos(l, 0.78, inverted: true), PipPos(r, 0.78, inverted: true)
            ]
        case .five:
            return [
                PipPos(l, 0.20), PipPos(r, 0.20),
                PipPos(c, 0.50),
                PipPos(l, 0.80, inverted: true), PipPos(r, 0.80, inverted: true)
            ]
        case .six:
            return [
                PipPos(l, 0.20), PipPos(r, 0.20),
                PipPos(l, 0.50), PipPos(r, 0.50),
                PipPos(l, 0.80, inverted: true), PipPos(r, 0.80, inverted: true)
            ]
        case .seven:
            return [
                PipPos(l, 0.17), PipPos(r, 0.17),
                PipPos(c, 0.34),
                PipPos(l, 0.52), PipPos(r, 0.52),
                PipPos(l, 0.80, inverted: true), PipPos(r, 0.80, inverted: true)
            ]
        case .eight:
            return [
                PipPos(l, 0.17), PipPos(r, 0.17),
                PipPos(c, 0.32),
                PipPos(l, 0.50), PipPos(r, 0.50),
                PipPos(c, 0.68, inverted: true),
                PipPos(l, 0.83, inverted: true), PipPos(r, 0.83, inverted: true)
            ]
        case .nine:
            return [
                PipPos(l, 0.16), PipPos(r, 0.16),
                PipPos(l, 0.38), PipPos(r, 0.38),
                PipPos(c, 0.50),
                PipPos(l, 0.62, inverted: true), PipPos(r, 0.62, inverted: true),
                PipPos(l, 0.84, inverted: true), PipPos(r, 0.84, inverted: true)
            ]
        case .ten:
            return [
                PipPos(l, 0.14), PipPos(r, 0.14),
                PipPos(c, 0.28),
                PipPos(l, 0.42), PipPos(r, 0.42),
                PipPos(l, 0.58, inverted: true), PipPos(r, 0.58, inverted: true),
                PipPos(c, 0.72, inverted: true),
                PipPos(l, 0.86, inverted: true), PipPos(r, 0.86, inverted: true)
            ]
        default:
            return []
        }
    }

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let pipSize = w * 0.20
            let suitColor: Color = card.suit.isRed ? .red : .black

            ZStack {
                ForEach(Array(pipPositions.enumerated()), id: \.offset) { _, pos in
                    Text(card.suit.symbol)
                        .font(.system(size: pipSize))
                        .foregroundStyle(suitColor)
                        .rotationEffect(.degrees(pos.inverted ? 180 : 0))
                        .position(x: pos.x * w, y: pos.y * h)
                }
            }
        }
    }
}

// MARK: - FaceCardCenter

private struct FaceCardCenter: View {
    let card: Card
    let cardWidth: CGFloat

    private var suitColor: Color { card.suit.isRed ? .red : .black }

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 6)
                .stroke(suitColor.opacity(0.15), lineWidth: 1.5)

            VStack(spacing: 2) {
                Text(card.suit.symbol)
                    .font(.system(size: cardWidth * 0.16))
                    .foregroundStyle(suitColor)
                Text(card.rank.rawValue)
                    .font(.system(size: cardWidth * 0.32, weight: .bold, design: .serif))
                    .foregroundStyle(suitColor)
                Text(card.suit.symbol)
                    .font(.system(size: cardWidth * 0.16))
                    .foregroundStyle(suitColor)
                    .rotationEffect(.degrees(180))
            }
        }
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
