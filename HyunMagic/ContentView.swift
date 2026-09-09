import SwiftUI

enum Route: Hashable {
    case trickDetail
}

struct ContentView: View {
    @Environment(\.localizationBundle) private var bundle
    @State private var isSettingsShown = false

    var body: some View {
        NavigationStack {
            List {
                NavigationLink(value: Route.trickDetail) {
                    Label {
                        Text("카드 선택 & 리빌", bundle: bundle)
                    } icon: {
                        Image(systemName: "suit.spade.fill")
                    }
                }
            }
            .navigationTitle("HyunMagic")
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .trickDetail:
                    TrickDetailView(title: "카드 선택 & 리빌") {
                        CardSelectRevealView()
                    }
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { isSettingsShown = true } label: {
                        Image(systemName: "gearshape")
                    }
                }
            }
            .sheet(isPresented: $isSettingsShown) {
                SettingsView()
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(AppSettingsService.shared)
}
