//
//  HyunMagicApp.swift
//  HyunMagic
//
//  Created by 김무현 on 2026/09/07.
//

import SwiftUI

@main
struct HyunMagicApp: App {
    @State private var settings = AppSettingsService.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(settings)
                .environment(\.locale, Locale(identifier: settings.language))
                .environment(\.localizationBundle, settings.bundle)
        }
    }
}
