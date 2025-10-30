//
//  AppSettings.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import Foundation

protocol AppSettingsProtocol {
    var showQuotesOnTop: Bool { get set }
    var enableAnalytics: Bool { get set }
}

/// Implementação baseada em UserDefaults.
/// ESTADO ATUAL: não é singleton para facilitar testes.
/// DESAFIO: transformar em Singleton seguro à thread e fácil de usar.
final class AppSettings: AppSettingsProtocol {
    private let defaults = UserDefaults.standard
    private enum Keys {
        static let showQuotesOnTop = "settings.showQuotesOnTop"
        static let enableAnalytics = "settings.enableAnalytics"
    }

    init() {}

    var showQuotesOnTop: Bool {
        get { defaults.bool(forKey: Keys.showQuotesOnTop) }
        set { defaults.set(newValue, forKey: Keys.showQuotesOnTop) }
    }

    var enableAnalytics: Bool {
        get {
            // default true se nunca setado
            if defaults.object(forKey: Keys.enableAnalytics) == nil { return true }
            return defaults.bool(forKey: Keys.enableAnalytics)
        }
        set { defaults.set(newValue, forKey: Keys.enableAnalytics) }
    }
}

