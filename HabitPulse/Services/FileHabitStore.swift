//
//  FileHabitStore.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import Foundation

final class FileHabitStore: HabitStore {
    private let fileURL: URL = {
        let dir = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        return dir.appendingPathComponent("habits.json")
    }()

    func load() throws -> [Habit] {
        guard FileManager.default.fileExists(atPath: fileURL.path) else { return [] }
        let data = try Data(contentsOf: fileURL)
        return try JSONDecoder().decode([Habit].self, from: data)
    }

    func save(_ habits: [Habit]) throws {
        let data = try JSONEncoder().encode(habits)
        try data.write(to: fileURL, options: .atomic)
    }
}

