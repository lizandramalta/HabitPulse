//
//  HabitListViewModel.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import Foundation
import SwiftUI

@MainActor
@Observable
final class HabitListViewModel {
    private(set) var habits: [Habit] = []
    var quote: Quote?
    var errorMessage: String?
    
    private let store: HabitStore
    private let quoteService: QuoteServiceProtocol
    private let analytics: AnalyticsProtocol
    
    init(store: HabitStore, quoteService: QuoteServiceProtocol, analytics: AnalyticsProtocol) {
        self.store = store
        self.quoteService = quoteService
        self.analytics = analytics
        load()
        Task { await loadQuote() }
    }
    
    func load() {
        do {
            habits = try store.load()
            Task {
                await analytics.log("habits_loaded", properties: ["count": habits.count])
            }
            
        } catch {
            errorMessage = "Falha ao carregar hábitos"
            Task {
                await analytics.log("habits_load_error", properties: ["error": String(describing: error)])
            }
        }
    }
    
    func addHabit(name: String) {
        habits.append(Habit(name: name))
        persist()
        Task {
            await analytics.log("habit_added", properties: ["name": name])
        }
        
    }
    
    func toggleDone(_ habit: Habit) {
        guard let idx = habits.firstIndex(of: habit) else { return }
        var updated = habits[idx]
        if updated.isDoneToday == false { updated.markDoneNow() }
        habits[idx] = updated
        persist()
        Task {
            await analytics.log("habit_done", properties: ["id": habit.id.uuidString])
        }
        
    }
    
    func delete(at offsets: IndexSet) {
        habits.remove(atOffsets: offsets)
        persist()
        Task {
            await analytics.log("habit_deleted", properties: ["remaining": habits.count])
        }
        
    }
    
    private func persist() {
        do { try store.save(habits) }
        catch {
            errorMessage = "Falha ao salvar hábitos"
            Task {
                await analytics.log("habits_save_error", properties: ["error": String(describing: error)])
            }
        }
        
    }
    
    private func loadQuote() async {
        do {
            let q = try await quoteService.fetchQuote()
            quote = q
            Task {
                await  analytics.log("quote_loaded", properties: ["author": q.author])
            }
            
        } catch {
            Task {
                await analytics.log("quote_error", properties: ["error": String(describing: error)])
            }
            
        }
    }
}

