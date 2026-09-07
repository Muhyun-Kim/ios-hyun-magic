import SwiftUI

struct TrickDetailView: View {
    @State private var isMagicStarted = false
    @State private var isDescriptionShown = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Button("마술시작") {
                isMagicStarted = true
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)

            Button("마술설명") {
                isDescriptionShown = true
            }
            .buttonStyle(.bordered)
            .controlSize(.large)
            Spacer()
        }
        .navigationTitle("카드 선택 & 리빌")
        .fullScreenCover(isPresented: $isMagicStarted) {
            CardSelectRevealView()
        }
        .sheet(isPresented: $isDescriptionShown) {
            DescriptionPlaceholderView()
        }
    }
}

private struct DescriptionPlaceholderView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "마술 설명",
                systemImage: "video.slash",
                description: Text("동영상 설명은 추후 추가 예정입니다.")
            )
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("닫기") { dismiss() }
                }
            }
        }
    }
}
