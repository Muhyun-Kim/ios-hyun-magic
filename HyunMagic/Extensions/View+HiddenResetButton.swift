import SwiftUI

// MARK: - HiddenResetButtonModifier
// COMMON.md 마술 종료 공통 패턴 구현체
// 좌상단 투명 버튼을 requiredTaps 회 연속 탭하면 onReset 실행

private struct HiddenResetButtonModifier: ViewModifier {
    let isActive: Bool
    let requiredTaps: Int
    let onReset: () -> Void

    @State private var tapCount = 0

    func body(content: Content) -> some View {
        content.overlay(alignment: .topLeading) {
            if isActive {
                Color.clear
                    .frame(width: 80, height: 80)
                    .contentShape(Rectangle())
                    .onTapGesture { handleTap() }
            }
        }
    }

    private func handleTap() {
        tapCount += 1
        if tapCount >= requiredTaps {
            tapCount = 0
            onReset()
        } else {
            DispatchQueue.main.asyncAfter(deadline: .now() + 3) {
                tapCount = 0
            }
        }
    }
}

extension View {
    /// 좌상단 투명 돌아가기 버튼을 추가한다. requiredTaps 회 연속 탭 시 onReset 실행.
    func hiddenResetButton(
        isActive: Bool = true,
        requiredTaps: Int = 2,
        onReset: @escaping () -> Void
    ) -> some View {
        modifier(HiddenResetButtonModifier(isActive: isActive, requiredTaps: requiredTaps, onReset: onReset))
    }
}
