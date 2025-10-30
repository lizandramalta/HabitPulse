//
//  Habit.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import Foundation

struct Habit: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var streak: Int
    var lastDone: Date?

    init(id: UUID = UUID(), name: String, streak: Int = 0, lastDone: Date? = nil) {
        self.id = id
        self.name = name
        self.streak = streak
        self.lastDone = lastDone
    }

    var isDoneToday: Bool {
        guard let last = lastDone else { return false }
        return Calendar.current.isDateInToday(last)
    }

    mutating func markDoneNow() {
        if !isDoneToday {
            streak += 1
        }
        lastDone = Date()
    }
}

