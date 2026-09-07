import Foundation
import Observation

@Observable
final class AppSettingsService {
    static let shared = AppSettingsService()

    var language: String {
        didSet { UserDefaults.standard.set(language, forKey: "app_language") }
    }

    var bundle: Bundle {
        Bundle.main.path(forResource: language, ofType: "lproj")
            .flatMap(Bundle.init(path:)) ?? .main
    }

    private init() {
        if let saved = UserDefaults.standard.string(forKey: "app_language") {
            language = saved
        } else {
            let preferred = Locale.preferredLanguages.first ?? "en"
            if preferred.hasPrefix("ko") { language = "ko" }
            else if preferred.hasPrefix("ja") { language = "ja" }
            else { language = "en" }
        }
    }
}
