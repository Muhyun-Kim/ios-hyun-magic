import SwiftUI

// MARK: - 시계 앱 색상 (Design.md "스톱워치" 참고)

private enum ClockColor {
    static let green = Color(red: 0.19, green: 0.82, blue: 0.35)
    static let greenBackground = Color(red: 0.05, green: 0.21, blue: 0.09)
    static let red = Color(red: 1.0, green: 0.27, blue: 0.23)
    static let redBackground = Color(red: 0.21, green: 0.06, blue: 0.05)
    static let grayBackground = Color(white: 0.2)
    static let separator = Color(white: 0.22)
}

private enum ClockTab: Hashable {
    case worldClock, alarms, stopwatch, timers
}

// MARK: - StopwatchView

/// 아이폰 기본 시계 앱의 스톱워치 화면 재현. 탭바는 장식용으로 스톱워치 탭에 고정된다.
struct StopwatchView: View {
    @Environment(\.localizationBundle) private var bundle
    @State private var viewModel: StopwatchViewModel
    private let onExit: () -> Void

    init(forcedValues: [Int], onExit: @escaping () -> Void) {
        _viewModel = State(initialValue: StopwatchViewModel(forcedValues: forcedValues))
        self.onExit = onExit
    }

    var body: some View {
        TabView(selection: .constant(ClockTab.stopwatch)) {
            Tab(value: ClockTab.worldClock) {
                Color.black.ignoresSafeArea()
            } label: {
                Label { Text("세계 시계", bundle: bundle) } icon: { Image(systemName: "globe") }
            }
            Tab(value: ClockTab.alarms) {
                Color.black.ignoresSafeArea()
            } label: {
                Label { Text("알람", bundle: bundle) } icon: { Image(systemName: "alarm.fill") }
            }
            Tab(value: ClockTab.stopwatch) {
                stopwatchContent
            } label: {
                Label { Text("스톱워치", bundle: bundle) } icon: { Image(systemName: "stopwatch.fill") }
            }
            Tab(value: ClockTab.timers) {
                Color.black.ignoresSafeArea()
            } label: {
                Label { Text("타이머", bundle: bundle) } icon: { Image(systemName: "timer") }
            }
        }
        .tint(.orange)
        .preferredColorScheme(.dark)
    }

    // MARK: - 스톱워치 탭

    private var stopwatchContent: some View {
        TimelineView(.animation(minimumInterval: nil, paused: !viewModel.isRunning)) { context in
            VStack(spacing: 0) {
                Text(verbatim: StopwatchViewModel.format(viewModel.elapsedCentis(at: context.date)))
                    .font(.system(size: 92, weight: .thin))
                    .monospacedDigit()
                    .foregroundStyle(.white)
                    .lineLimit(1)
                    .minimumScaleFactor(0.5)
                    .padding(.horizontal, 16)
                    .containerRelativeFrame(.vertical) { height, _ in height * 0.4 }

                controls
                    .padding(.horizontal, 16)
                    .padding(.bottom, 16)

                lapList(currentLap: viewModel.currentLapCentis(at: context.date))
            }
        }
        .background(Color.black.ignoresSafeArea())
        .hiddenResetButton(onReset: onExit)
    }

    // MARK: - 버튼

    private var controls: some View {
        HStack {
            if viewModel.isRunning {
                ClockButton(title: "랩", foreground: .white, background: ClockColor.grayBackground) {
                    viewModel.lap()
                }
            } else if viewModel.hasStarted {
                ClockButton(title: "재설정", foreground: .white, background: ClockColor.grayBackground) {
                    viewModel.reset()
                }
            } else {
                ClockButton(title: "랩", foreground: .white, background: ClockColor.grayBackground, isEnabled: false) {}
            }

            Spacer()
            pageIndicator
            Spacer()

            if viewModel.isRunning {
                ClockButton(title: "중단", foreground: ClockColor.red, background: ClockColor.redBackground) {
                    viewModel.stop()
                }
            } else {
                ClockButton(title: "시작", foreground: ClockColor.green, background: ClockColor.greenBackground) {
                    viewModel.start()
                }
            }
        }
    }

    /// 디지털/아날로그 페이지 표시 점 (장식용)
    private var pageIndicator: some View {
        HStack(spacing: 8) {
            Circle().fill(Color.white).frame(width: 7, height: 7)
            Circle().fill(Color(white: 0.35)).frame(width: 7, height: 7)
        }
    }

    // MARK: - 랩 목록

    private func lapList(currentLap: Int) -> some View {
        let laps = viewModel.completedLaps
        let fastest = laps.count >= 2 ? laps.min() : nil
        let slowest = laps.count >= 2 ? laps.max() : nil

        return ScrollView {
            LazyVStack(spacing: 0) {
                ClockColor.separator.frame(height: 0.5)
                if viewModel.hasStarted {
                    lapRow(number: laps.count + 1, centis: currentLap, color: .white)
                }
                ForEach(Array(laps.enumerated().reversed()), id: \.offset) { index, lap in
                    let color: Color = lap == fastest ? ClockColor.green
                        : lap == slowest ? ClockColor.red
                        : .white
                    lapRow(number: index + 1, centis: lap, color: color)
                }
            }
            .padding(.horizontal, 16)
        }
        .scrollIndicators(.hidden)
    }

    private func lapRow(number: Int, centis: Int, color: Color) -> some View {
        VStack(spacing: 0) {
            HStack {
                Text("랩 \(number)", bundle: bundle)
                Spacer()
                Text(verbatim: StopwatchViewModel.format(centis))
                    .monospacedDigit()
            }
            .font(.system(size: 17))
            .foregroundStyle(color)
            .padding(.vertical, 12)

            ClockColor.separator.frame(height: 0.5)
        }
    }
}

// MARK: - ClockButton

/// 시계 앱의 원형 버튼 (안쪽에 검은 링)
private struct ClockButton: View {
    @Environment(\.localizationBundle) private var bundle
    let title: LocalizedStringKey
    let foreground: Color
    let background: Color
    var isEnabled = true
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle().fill(background)
                Circle()
                    .stroke(Color.black, lineWidth: 2)
                    .padding(3)
                Text(title, bundle: bundle)
                    .font(.system(size: 17))
                    .foregroundStyle(isEnabled ? foreground : foreground.opacity(0.5))
            }
            .frame(width: 84, height: 84)
        }
        .buttonStyle(.plain)
        .disabled(!isEnabled)
    }
}

#Preview {
    StopwatchView(forcedValues: [20, 26, 12, 5]) {}
}
