//
//  HabitPulseApp.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import SwiftUI

@main
struct HabitPulseApp: App {
    // Dependências padrão (aqui ainda sem singletons)
    private let store: HabitStore = FileHabitStore()
    private let settings = AppSettings.shared          // TODO: você vai trocar para .shared
    private let analytics = AnalyticsManager.shared  // TODO: você vai trocar para .shared
    private let quoteService = QuoteService(client: NetworkClient())

    var body: some Scene {
        WindowGroup {
            HabitListView(
                viewModel: HabitListViewModel(
                    store: store,
                    quoteService: quoteService,
                    analytics: analytics
                )
            )
            .environment(SettingsViewModel(settings: settings, analytics: analytics))
        }
    }
}
