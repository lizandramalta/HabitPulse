//
//  QuoteService.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import Foundation

protocol QuoteServiceProtocol {
    func fetchQuote() async throws -> Quote
}

/// Serviço que simula uma API. Você pode trocar por um endpoint real depois.
struct QuoteService: QuoteServiceProtocol {
    let client: NetworkClientProtocol

    func fetchQuote() async throws -> Quote {
        // Mock local (sem dependência de internet)
        let sample = Quote(text: "Small steps, big wins.", author: "HabitPulse")
        try await Task.sleep(nanoseconds: 250_000_000)
        return sample
    }
}
