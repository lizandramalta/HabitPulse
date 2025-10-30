//
//  HabitRowView.swift
//  HabitPulse
//
//  Created by Lizandra Malta on 30/10/25.
//

import SwiftUI

struct HabitRowView: View {
    let habit: Habit
    let onTapDone: () -> Void

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(habit.name).font(.body)
                Text("Streak: \(habit.streak)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            Spacer()
            Button {
                onTapDone()
            } label: {
                Image(systemName: habit.isDoneToday ? "checkmark.circle.fill" : "circle")
                    .imageScale(.large)
            }
            .buttonStyle(.plain)
        }
    }
}

