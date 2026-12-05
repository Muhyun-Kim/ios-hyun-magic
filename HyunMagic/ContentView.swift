import SwiftUI

enum Route: Hashable {
    case cardSelectReveal
    case cardPenetration
    case stopwatch
}

struct ContentView: View {
    @Environment(\.localizationBundle) private var bundle
    @State private var isSettingsShown = false

    var body: some View {
        NavigationStack {
            List {
                NavigationLink(value: Route.cardSelectReveal) {
                    Label {
                        Text("카드 선택 & 리빌", bundle: bundle)
                    } icon: {
                        Image(systemName: "suit.spade.fill")
                    }
                }
                NavigationLink(value: Route.cardPenetration) {
                    Label {
                        Text("카드 관통", bundle: bundle)
                    } icon: {
                        Image(systemName: "rectangle.portrait.and.arrow.forward")
                    }
                }
                NavigationLink(value: Route.stopwatch) {
                    Label {
                        Text("스톱워치", bundle: bundle)
                    } icon: {
                        Image(systemName: "stopwatch")
                    }
                }
            }
            .navigationTitle("HyunMagic")
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .cardSelectReveal:
                    TrickDetailView(title: "카드 선택 & 리빌") {
                        CardSelectRevealView()
                    }
                case .cardPenetration:
                    TrickDetailView(title: "카드 관통") {
                        CardPenetrationView()
                    }
                case .stopwatch:
                    TrickDetailView(title: "스톱워치") {
                        StopwatchTrickView()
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
