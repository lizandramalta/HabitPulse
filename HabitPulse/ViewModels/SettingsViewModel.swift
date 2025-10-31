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
        self.showQuotesOnTop = false
        self.enableAnalytics = true
        
        Task { [weak self] in
            guard let self else { return }
            self.showQuotesOnTop = await settings.getShowQuotesOnTop()
            self.enableAnalytics = await settings.getEnableAnalytics()
        }
    }
    
    func save() {
        Task {
            await settings.setShowQuotesOnTop(showQuotesOnTop)
            await settings.setEnableAnalytics(enableAnalytics)
            await analytics.log("settings_saved", properties: [
                "showQuotesOnTop": showQuotesOnTop,
                "enableAnalytics": enableAnalytics
            ])
        }
        
    }
}

