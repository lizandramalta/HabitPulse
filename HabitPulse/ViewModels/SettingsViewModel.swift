//
//  SettingsViewModel.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import Foundation


@MainActor
@Observable
final class SettingsViewModel {
    var showQuotesOnTop: Bool
    var enableAnalytics: Bool
    
    private var settings: AppSettingsProtocol
    private let analytics: AnalyticsProtocol
    
    init(settings: AppSettingsProtocol, analytics: AnalyticsProtocol) {
        self.settings = settings
        self.analytics = analytics
        self.showQuotesOnTop = settings.showQuotesOnTop
        self.enableAnalytics = settings.enableAnalytics
    }
    
    func save() {
        settings.showQuotesOnTop = showQuotesOnTop
        settings.enableAnalytics = enableAnalytics
        analytics.log("settings_saved", properties: [
            "showQuotesOnTop": showQuotesOnTop,
            "enableAnalytics": enableAnalytics
        ])
    }
}
