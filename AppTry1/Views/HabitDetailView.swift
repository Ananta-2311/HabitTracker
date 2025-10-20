//
//  HabitDetailView.swift
//  AppTry1
//
//  Created by Ananta Aryal on 10/18/25.
//

import SwiftUI

struct HabitDetailView: View {
    let habit: Habit
    @ObservedObject var habitStore: HabitStore
    @State private var showingEditView = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                VStack(spacing: 16) {
                    ZStack {
                        Circle()
                            .fill(getColorForName(habit.color))
                            .frame(width: 100, height: 100)
                        
                        Image(systemName: habit.icon)
                            .font(.system(size: 40))
                            .foregroundColor(.white)
                    }
                    
                    VStack(spacing: 8) {
                        Text(habit.title)
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .multilineTextAlignment(.center)
                        
                        if !habit.description.isEmpty {
                            Text(habit.description)
                                .font(.body)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                        }
                    }
                }
                
                // Stats Cards
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 2), spacing: 16) {
                    StatCard(
                        title: "Current Streak",
                        value: "\(habit.currentStreak)",
                        subtitle: "days",
                        color: .orange,
                        icon: "flame.fill"
                    )
                    
                    StatCard(
                        title: "Longest Streak",
                        value: "\(habit.longestStreak)",
                        subtitle: "days",
                        color: .blue,
                        icon: "trophy.fill"
                    )
                    
                    StatCard(
                        title: "Completed",
                        value: "\(habit.completedDays.count)",
                        subtitle: "days",
                        color: .green,
                        icon: "checkmark.circle.fill"
                    )
                    
                    StatCard(
                        title: "Progress",
                        value: "\(Int(habit.progressPercentage * 100))",
                        subtitle: "%",
                        color: .purple,
                        icon: "chart.bar.fill"
                    )
                }
                
                // Progress Bar
                VStack(alignment: .leading, spacing: 12) {
                    HStack {
                        Text("Progress to Goal")
                            .font(.headline)
                        Spacer()
                        Text("\(habit.completedDays.count) / \(habit.targetDays)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    AnimatedProgressView(
                        progress: habit.progressPercentage,
                        color: getColorForName(habit.color),
                        height: 12
                    )
                    .frame(height: 12)
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
                
                // Today's Action
                VStack(spacing: 16) {
                    Text("Today's Action")
                        .font(.headline)
                    
                    Button(action: {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                            habitStore.toggleHabitToday(habit)
                        }
                    }) {
                        HStack {
                            Image(systemName: habit.isCompletedToday ? "checkmark.circle.fill" : "circle")
                                .font(.title2)
                            
                            Text(habit.isCompletedToday ? "Completed Today!" : "Mark as Complete")
                                .fontWeight(.semibold)
                        }
                        .foregroundColor(habit.isCompletedToday ? .green : .primary)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(habit.isCompletedToday ? Color.green.opacity(0.1) : Color.gray.opacity(0.1))
                        )
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                
                // Calendar View
                VStack(alignment: .leading, spacing: 12) {
                    Text("Recent Activity")
                        .font(.headline)
                    
                    CalendarHeatmapView(habit: habit)
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
            }
            .padding()
        }
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                HStack {
                    Button("Edit") {
                        showingEditView = true
                    }
                    
                    Button("Delete") {
                        habitStore.deleteHabit(habit)
                    }
                    .foregroundColor(.red)
                }
            }
        }
        .sheet(isPresented: $showingEditView) {
            EditHabitView(habit: habit, habitStore: habitStore)
                .frame(minWidth: 500, minHeight: 600)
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

struct StatCard: View {
    let title: String
    let value: String
    let subtitle: String
    let color: Color
    let icon: String
    
    var body: some View {
        VStack(spacing: 8) {
            HStack {
                Image(systemName: icon)
                    .foregroundColor(color)
                Spacer()
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(value)
                    .font(.title)
                    .foregroundColor(.primary)
                    .fontWeight(.bold)
                
                Text(subtitle)
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Text(title)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
        .background(Color(nsColor: .windowBackgroundColor))
        .cornerRadius(12)
        .shadow(color: .black.opacity(0.1), radius: 2, x: 0, y: 1)
        .contentShape(Rectangle())
    }
}

struct CalendarHeatmapView: View {
    let habit: Habit
    private let calendar = Calendar.current
    private let dateFormatter = DateFormatter()
    
    init(habit: Habit) {
        self.habit = habit
        dateFormatter.dateFormat = "MMM"
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            // Month labels
            HStack {
                ForEach(0..<12) { monthOffset in
                    let monthDate = calendar.date(byAdding: .month, value: -monthOffset, to: Date()) ?? Date()
                    Text(dateFormatter.string(from: monthDate))
                        .font(.caption2)
                        .foregroundColor(.secondary)
                        .frame(maxWidth: .infinity)
                }
            }
            
            // Calendar grid
            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 2), count: 12), spacing: 2) {
                ForEach(0..<365, id: \.self) { dayOffset in
                    let date = calendar.date(byAdding: .day, value: -dayOffset, to: Date()) ?? Date()
                    let isCompleted = habit.completedDays.contains { calendar.isDate($0, inSameDayAs: date) }
                    
                    Rectangle()
                        .fill(isCompleted ? Color.green : Color.gray.opacity(0.3))
                        .frame(width: 8, height: 8)
                        .cornerRadius(2)
                }
            }
        }
    }
}

struct EditHabitView: View {
    @State var habit: Habit
    @ObservedObject var habitStore: HabitStore
    @Environment(\.dismiss) private var dismiss
    
    @State private var title: String
    @State private var description: String
    @State private var selectedColor: String
    @State private var selectedIcon: String
    @State private var targetDays: Int
    @State private var hasReminder: Bool
    @State private var reminderTime: Date
    @State private var isActive: Bool
    
    let colors = ["blue", "red", "green", "orange", "purple", "pink", "yellow", "indigo"]
    let icons = ["star.fill", "heart.fill", "flame.fill", "leaf.fill", "book.fill", "dumbbell.fill", "brain.head.profile", "moon.fill"]
    
    init(habit: Habit, habitStore: HabitStore) {
        self.habit = habit
        self.habitStore = habitStore
        self._title = State(initialValue: habit.title)
        self._description = State(initialValue: habit.description)
        self._selectedColor = State(initialValue: habit.color)
        self._selectedIcon = State(initialValue: habit.icon)
        self._targetDays = State(initialValue: habit.targetDays)
        self._hasReminder = State(initialValue: habit.reminderTime != nil)
        self._reminderTime = State(initialValue: habit.reminderTime ?? Date())
        self._isActive = State(initialValue: habit.isActive)
    }
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    // Habit Details
                    GroupBox("Habit Details") {
                        VStack(alignment: .leading, spacing: 12) {
                            TextField("Habit Title", text: $title)
                            TextField("Description", text: $description, axis: .vertical)
                                .lineLimit(2...4)
                        }
                        .padding(8)
                    }

                    // Appearance
                    GroupBox("Appearance") {
                        VStack(alignment: .leading, spacing: 16) {
                            VStack(alignment: .leading, spacing: 8) {
                                Text("Color")
                                    .font(.headline)
                                LazyVGrid(columns: [GridItem(.fixed(44)), GridItem(.fixed(44)), GridItem(.fixed(44)), GridItem(.fixed(44))], spacing: 12) {
                                    ForEach(colors, id: \.self) { color in
                                        Circle()
                                            .fill(getColorForName(color))
                                            .frame(width: 32, height: 32)
                                            .overlay(
                                                Circle().stroke(selectedColor == color ? Color.primary : Color.clear, lineWidth: 2)
                                            )
                                            .onTapGesture { selectedColor = color }
                                    }
                                }
                            }

                            VStack(alignment: .leading, spacing: 8) {
                                Text("Icon")
                                    .font(.headline)
                                LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                                    ForEach(icons, id: \.self) { icon in
                                        Button(action: { selectedIcon = icon }) {
                                            ZStack {
                                                RoundedRectangle(cornerRadius: 8)
                                                    .fill(selectedIcon == icon ? Color.gray.opacity(0.2) : Color.clear)
                                                Image(systemName: icon)
                                                    .font(.title3)
                                                    .frame(maxWidth: .infinity, minHeight: 40)
                                            }
                                        }
                                        .buttonStyle(.plain)
                                    }
                                }
                            }
                        }
                        .padding(8)
                    }

                    // Settings
                    GroupBox("Settings") {
                        VStack(alignment: .leading, spacing: 16) {
                            Toggle("Active", isOn: $isActive)

                            VStack(alignment: .leading, spacing: 8) {
                                Text("Target Days: \(targetDays)")
                                Slider(value: Binding(get: { Double(targetDays) }, set: { targetDays = Int($0) }), in: 7...365, step: 1)
                                    .accentColor(getColorForName(selectedColor))
                            }

                            Toggle("Enable Reminder", isOn: $hasReminder)
                            if hasReminder {
                                DatePicker("Reminder Time", selection: $reminderTime, displayedComponents: .hourAndMinute)
                            }
                        }
                        .padding(8)
                    }

                    HStack {
                        Spacer()
                        Button("Save Changes") { saveChanges() }
                            .disabled(title.isEmpty)
                        Button("Cancel") { dismiss() }
                    }
                }
                .padding(20)
            }
            .navigationTitle("Edit Habit")
        }
        .frame(minWidth: 500, minHeight: 600)
    }
    
    private func saveChanges() {
        habit.title = title
        habit.description = description
        habit.color = selectedColor
        habit.icon = selectedIcon
        habit.targetDays = targetDays
        habit.reminderTime = hasReminder ? reminderTime : nil
        habit.isActive = isActive
        
        habitStore.updateHabit(habit)
        dismiss()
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
    HabitDetailView(habit: Habit(title: "Morning Exercise", description: "30 minutes of cardio"), habitStore: HabitStore())
}
