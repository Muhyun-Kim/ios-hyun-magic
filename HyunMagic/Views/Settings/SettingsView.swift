import SwiftUI

struct SettingsView: View {
    @Environment(AppSettingsService.self) private var settings
    @Environment(\.localizationBundle) private var bundle
    @Environment(\.dismiss) private var dismiss

    private let languages: [(code: String, label: String)] = [
        ("ko", "한국어"),
        ("ja", "日本語"),
        ("en", "English")
    ]

    var body: some View {
        @Bindable var settings = settings

        NavigationStack {
            Form {
                Section {
                    Picker(selection: $settings.language) {
                        ForEach(languages, id: \.code) { lang in
                            Text(lang.label).tag(lang.code)
                        }
                    } label: {
                        Text("언어", bundle: bundle)
                    }
                }
            }
            .navigationTitle(Text("설정", bundle: bundle))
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

#Preview {
    SettingsView()
        .environment(AppSettingsService.shared)
}
