//
//  SettingsView.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import SwiftUI

struct SettingsView: View {
    @Environment(\.dismiss) var dismiss
    @Environment(SettingsViewModel.self) private var viewModel

    var body: some View {
        Form {
            Section("Interface") {
                Toggle("Mostrar frase do dia no topo", isOn: Binding(
                    get: { viewModel.showQuotesOnTop },
                    set: { viewModel.showQuotesOnTop = $0 }
                ))
            }
            Section("Privacidade") {
                Toggle("Ativar analytics", isOn: Binding(
                    get: { viewModel.enableAnalytics },
                    set: { viewModel.enableAnalytics = $0 }
                ))
            }
        }
        .navigationTitle("Configurações")
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button("Fechar") { dismiss() }
            }
            ToolbarItem(placement: .topBarTrailing) {
                Button("Salvar") { viewModel.save(); dismiss() }
            }
        }
    }
}

