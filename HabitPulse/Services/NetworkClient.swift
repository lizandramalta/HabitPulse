//
//  NetworkClient.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import Foundation

protocol NetworkClientProtocol {
    func get(url: URL) async throws -> (Data, URLResponse)
}

/// Cliente simples sobre URLSession.
/// Aqui fica fácil trocar por mocks em testes.
struct NetworkClient: NetworkClientProtocol {
    func get(url: URL) async throws -> (Data, URLResponse) {
        try await URLSession.shared.data(from: url)
    }
}

