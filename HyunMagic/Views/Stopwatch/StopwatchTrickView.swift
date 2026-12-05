import SwiftUI

/// 스톱워치 트릭 전체 흐름: 설정(x, y, 연산) → 시계 앱 스톱워치
struct StopwatchTrickView: View {
    @Environment(\.localizationBundle) private var bundle
    @Environment(\.dismiss) private var dismiss
    @State private var setupViewModel = StopwatchSetupViewModel()

    var body: some View {
        if let forcedValues = setupViewModel.forcedValues {
            StopwatchView(forcedValues: forcedValues) { dismiss() }
        } else {
            NavigationStack {
                StopwatchSetupView(viewModel: setupViewModel)
                    .toolbar {
                        ToolbarItem(placement: .cancellationAction) {
                            Button { dismiss() } label: {
                                Text("닫기", bundle: bundle)
                            }
                        }
                    }
            }
        }
    }
}
