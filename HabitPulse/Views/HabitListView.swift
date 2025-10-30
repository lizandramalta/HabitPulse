//
//  HabitListView.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import SwiftUI

struct HabitListView: View {
    @State var viewModel: HabitListViewModel
    @Environment(SettingsViewModel.self) private var settingsVM
    @State private var newHabit: String = ""
    @State private var showSettings = false

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                if settingsVM.showQuotesOnTop, let quote = viewModel.quote {
                    quoteHeader(quote)
                }
                List {
                    Section("Adicionar hábito") {
                        HStack {
                            TextField("Nome do hábito", text: $newHabit)
                            Button("Adicionar") {
                                guard !newHabit.trimmingCharacters(in: .whitespaces).isEmpty else { return }
                                viewModel.addHabit(name: newHabit)
                                newHabit = ""
                            }
                        }
                    }
                    Section("Meus hábitos") {
                        ForEach(viewModel.habits) { habit in
                            HabitRowView(habit: habit) {
                                viewModel.toggleDone(habit)
                            }
                        }
                        .onDelete(perform: viewModel.delete)
                    }
                }
                .listStyle(.insetGrouped)
            }
            .navigationTitle("HabitPulse")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showSettings = true
                    } label: { Image(systemName: "gearshape") }
                }
            }
            .sheet(isPresented: $showSettings) {
                NavigationStack {
                    SettingsView()
                        
                }
            }
            .alert("Erro", isPresented: .constant(viewModel.errorMessage != nil), actions: {
                Button("OK", role: .cancel) { viewModel.errorMessage = nil }
            }, message: {
                if let msg = viewModel.errorMessage { Text(msg) }
            })
        }
    }

    @ViewBuilder
    private func quoteHeader(_ quote: Quote) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Frase do dia")
                .font(.caption)
                .foregroundStyle(.secondary)
            Text("“\(quote.text)”")
                .font(.headline)
            Text("— \(quote.author)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding()
    }
}

