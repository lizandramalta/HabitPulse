//
//  HabitStore.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import Foundation

protocol HabitStore {
    func load() throws -> [Habit]
    func save(_ habits: [Habit]) throws
}
