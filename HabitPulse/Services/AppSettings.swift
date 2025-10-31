//
//  AppSettings.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import Foundation

protocol AppSettingsProtocol {
    func getShowQuotesOnTop() async -> Bool
    func setShowQuotesOnTop(_ newValue: Bool) async
    func getEnableAnalytics() async -> Bool
    func setEnableAnalytics(_ newValue: Bool) async
}


actor AppSettings: AppSettingsProtocol {
    static let shared = AppSettings()
    private let defaults = UserDefaults.standard
    
    private enum Keys {
        static let showQuotesOnTop = "settings.showQuotesOnTop"
        static let enableAnalytics = "settings.enableAnalytics"
    }
    
    private init() {}
    
    internal func getShowQuotesOnTop() -> Bool {
        defaults.bool(forKey: Keys.showQuotesOnTop)
    }
    
    internal func setShowQuotesOnTop(_ newValue: Bool) {
        defaults.set(newValue, forKey: Keys.showQuotesOnTop)
    }
    
    internal func getEnableAnalytics() -> Bool {
        if defaults.object(forKey: Keys.enableAnalytics) == nil { return true }
        return defaults.bool(forKey: Keys.enableAnalytics)
    }
    
    internal func setEnableAnalytics(_ newValue: Bool) {
        defaults.set(newValue, forKey: Keys.enableAnalytics)
    }
}

