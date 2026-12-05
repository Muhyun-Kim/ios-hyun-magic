import SwiftUI

/// 마술사용 설정 화면: 목표 숫자(x) → 정지 횟수(y) → 연산 선택
struct StopwatchSetupView: View {
    @Environment(\.localizationBundle) private var bundle
    @Bindable var viewModel: StopwatchSetupViewModel

    var body: some View {
        Form {
            Section {
                TextField(text: $viewModel.targetText, prompt: Text("숫자 입력", bundle: bundle)) {
                    Text("목표 숫자", bundle: bundle)
                }
                .keyboardType(.numberPad)
                .font(.title2.monospacedDigit())
            } header: {
                Text("목표 숫자", bundle: bundle)
            } footer: {
                Text("최대 8자리", bundle: bundle)
            }

            Section {
                Stepper(value: $viewModel.stops, in: StopwatchSetupViewModel.stopRange) {
                    Text("\(viewModel.stops)회", bundle: bundle)
                }
            } header: {
                Text("정지 횟수", bundle: bundle)
            }

            Section {
                ForEach(ForceOperation.allCases, id: \.self) { operation in
                    operationRow(operation)
                }
            } header: {
                Text("연산", bundle: bundle)
            }
        }
        .navigationTitle(Text("스톱워치", bundle: bundle))
        .toolbar {
            ToolbarItem(placement: .confirmationAction) {
                Button { viewModel.confirm() } label: {
                    Text("확인", bundle: bundle)
                }
                .disabled(!viewModel.canConfirm)
            }
        }
    }

    private func operationRow(_ operation: ForceOperation) -> some View {
        let availability = viewModel.availability(of: operation)

        return Button {
            viewModel.select(operation)
        } label: {
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    title(of: operation)
                        .foregroundStyle(availability.isAvailable ? .primary : .secondary)
                    if case .unavailable(let reason) = availability {
                        reasonText(reason)
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
                Spacer()
                if viewModel.selectedOperation == operation {
                    Image(systemName: "checkmark")
                        .foregroundStyle(.tint)
                }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        .disabled(!availability.isAvailable)
    }

    private func title(of operation: ForceOperation) -> Text {
        switch operation {
        case .concatenate: Text("이어 붙이기", bundle: bundle)
        case .add:         Text("더하기", bundle: bundle)
        case .multiply:    Text("곱하기", bundle: bundle)
        }
    }

    private func reasonText(_ reason: ForceUnavailableReason) -> Text {
        switch reason {
        case .noTarget:
            Text("숫자를 입력하세요", bundle: bundle)
        case let .digitCount(stops, minDigits, maxDigits):
            Text("\(stops)번 정지에는 \(minDigits)~\(maxDigits)자리 숫자가 필요합니다", bundle: bundle)
        case let .tooSmall(min):
            Text("숫자가 너무 작습니다 (최소 \(min))", bundle: bundle)
        case let .tooLarge(max):
            Text("숫자가 너무 큽니다 (최대 \(max))", bundle: bundle)
        case .largePrimeFactor:
            Text("97보다 큰 소인수가 있습니다", bundle: bundle)
        case let .cannotSplit(stops):
            Text("\(stops)개의 두 자리 숫자로 나눌 수 없습니다", bundle: bundle)
        }
    }
}

#Preview {
    NavigationStack {
        StopwatchSetupView(viewModel: StopwatchSetupViewModel())
    }
}
