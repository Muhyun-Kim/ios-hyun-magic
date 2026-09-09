import SwiftUI

struct TrickDetailView<MagicView: View>: View {
    @Environment(\.localizationBundle) private var bundle
    let title: LocalizedStringKey
    @ViewBuilder let magicView: () -> MagicView

    @State private var isMagicStarted = false
    @State private var isDescriptionShown = false

    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            Button {
                isMagicStarted = true
            } label: {
                Text("마술시작", bundle: bundle)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)

            Button {
                isDescriptionShown = true
            } label: {
                Text("마술설명", bundle: bundle)
            }
            .buttonStyle(.bordered)
            .controlSize(.large)
            Spacer()
        }
        .navigationTitle(Text(title, bundle: bundle))
        .fullScreenCover(isPresented: $isMagicStarted) {
            magicView()
        }
        .sheet(isPresented: $isDescriptionShown) {
            DescriptionPlaceholderView()
        }
    }
}

private struct DescriptionPlaceholderView: View {
    @Environment(\.localizationBundle) private var bundle
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            ContentUnavailableView {
                Label {
                    Text("마술 설명", bundle: bundle)
                } icon: {
                    Image(systemName: "video.slash")
                }
            } description: {
                Text("동영상 설명은 추후 추가 예정입니다.", bundle: bundle)
            }
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button { dismiss() } label: {
                        Text("닫기", bundle: bundle)
                    }
                }
            }
        }
    }
}
