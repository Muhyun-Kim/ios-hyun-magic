import SwiftUI

enum Route: Hashable {
    case trickDetail
}

struct ContentView: View {
    var body: some View {
        NavigationStack {
            List {
                NavigationLink(value: Route.trickDetail) {
                    Label("카드 선택 & 리빌", systemImage: "suit.spade.fill")
                }
            }
            .navigationTitle("HyunMagic")
            .navigationDestination(for: Route.self) { route in
                switch route {
                case .trickDetail:
                    TrickDetailView()
                }
            }
        }
    }
}

#Preview {
    ContentView()
}
