//
//  AnalyticsManager.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import Foundation

protocol AnalyticsProtocol {
    func log(_ event: String, properties: [String: Any]?) async
}

/// Implementação simples que escreve em um arquivo local e no console.
/// DESAFIO: transformar em Singleton; adicionar fila serial para thread-safety.
actor AnalyticsManager: AnalyticsProtocol {
    static var shared = AnalyticsManager()
    
    private let fileURL: URL = {
        let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return dir.appendingPathComponent("analytics.log")
    }()

    private init() {}

    func log(_ event: String, properties: [String: Any]? = nil) {
        let line: String = {
            let props = properties.flatMap { try? JSONSerialization.data(withJSONObject: $0) }
                .flatMap { String(data: $0, encoding: .utf8) } ?? "{}"
            return "[\(ISO8601DateFormatter().string(from: Date()))] \(event) \(props)\n"
        }()

        // Console
        print("Analytics:", line)

        // Arquivo
        do {
            if FileManager.default.fileExists(atPath: fileURL.path) {
                let handle = try FileHandle(forWritingTo: fileURL)
                try handle.seekToEnd()
                if let data = line.data(using: .utf8) { try handle.write(contentsOf: data) }
                try handle.close()
            } else {
                try line.write(to: fileURL, atomically: true, encoding: .utf8)
            }
        } catch {
            print("Analytics write error:", error)
        }
    }
}

