//
//  ContentView.swift
//  AppTry1
//
//  Created by Ananta Aryal on 10/18/25.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var habitStore = HabitStore()
    @State private var showingAddHabit = false
    
    var body: some View {
        NavigationView {
            VStack {
                if habitStore.habits.isEmpty {
                    EmptyStateView(showingAddHabit: $showingAddHabit)
                } else {
                    List {
                        ForEach(habitStore.habits) { habit in
                            NavigationLink(destination: HabitDetailView(habit: habit, habitStore: habitStore)) {
                                HabitRowView(habit: habit, habitStore: habitStore)
                            }
                        }
                        .onDelete(perform: deleteHabits)
                    }
                }
            }
            .navigationTitle("Habit Builder")
            .toolbar {
                ToolbarItem(placement: .primaryAction) {
                    Button(action: { showingAddHabit = true }) {
                        HStack {
                            Image(systemName: "plus")
                            Text("Add Habit")
                        }
                    }
                }
            }
            .sheet(isPresented: $showingAddHabit) {
                AddHabitView(habitStore: habitStore)
            }
        }
        .frame(minWidth: 600, minHeight: 400)
    }
    
    private func deleteHabits(offsets: IndexSet) {
        for index in offsets {
            let habit = habitStore.habits[index]
            habitStore.deleteHabit(habit)
        }
    }
    
    private func getColorForName(_ name: String) -> Color {
        switch name {
        case "blue":
            return .blue
        case "red":
            return .red
        case "green":
            return .green
        case "orange":
            return .orange
        case "purple":
            return .purple
        case "pink":
            return .pink
        case "yellow":
            return .yellow
        case "indigo":
            return .indigo
        default:
            return .blue
        }
    }
}

#Preview {
    ContentView()
}
