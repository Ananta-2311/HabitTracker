//
//  AddHabitView.swift
//  AppTry1
//
//  Created by Ananta Aryal on 10/18/25.
//

import SwiftUI

struct AddHabitView: View {
    @ObservedObject var habitStore: HabitStore
    @Environment(\.dismiss) private var dismiss
    
    @State private var title = ""
    @State private var description = ""
    @State private var selectedColor = "blue"
    @State private var selectedIcon = "star.fill"
    @State private var targetDays = 30
    @State private var hasReminder = false
    @State private var reminderTime = Date()
    
    let colors = ["blue", "red", "green", "orange", "purple", "pink", "yellow", "indigo"]
    let icons = ["star.fill", "heart.fill", "flame.fill", "leaf.fill", "book.fill", "dumbbell.fill", "brain.head.profile", "moon.fill"]
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Habit Details Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Habit Details")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        VStack(spacing: 12) {
                            TextField("Habit Title", text: $title)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .font(.title3)
                            
                            TextField("Description (Optional)", text: $description, axis: .vertical)
                                .textFieldStyle(RoundedBorderTextFieldStyle())
                                .lineLimit(2...4)
                        }
                        .padding(.horizontal)
                    }
                
                    // Appearance Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Appearance")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        VStack(spacing: 16) {
                            // Color Selection
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Color")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                
                                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 12) {
                                    ForEach(colors, id: \.self) { color in
                                        Circle()
                                            .fill(getColorForName(color))
                                            .frame(width: 50, height: 50)
                                            .overlay(
                                                Circle()
                                                    .stroke(selectedColor == color ? Color.primary : Color.clear, lineWidth: 3)
                                            )
                                            .onTapGesture {
                                                selectedColor = color
                                            }
                                    }
                                }
                            }
                            
                            // Icon Selection
                            VStack(alignment: .leading, spacing: 12) {
                                Text("Icon")
                                    .font(.subheadline)
                                    .fontWeight(.medium)
                                
                                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 12) {
                                    ForEach(icons, id: \.self) { icon in
                                        ZStack {
                                            Circle()
                                                .fill(Color.gray.opacity(0.2))
                                                .frame(width: 50, height: 50)
                                            
                                            Image(systemName: icon)
                                                .font(.title2)
                                                .foregroundColor(.primary)
                                        }
                                        .overlay(
                                            Circle()
                                                .stroke(selectedIcon == icon ? Color.primary : Color.clear, lineWidth: 3)
                                        )
                                        .onTapGesture {
                                            selectedIcon = icon
                                        }
                                    }
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                
                    // Goal Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Goal")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Target Days: \(targetDays)")
                                .font(.subheadline)
                                .fontWeight(.medium)
                            
                            Slider(value: Binding(
                                get: { Double(targetDays) },
                                set: { targetDays = Int($0) }
                            ), in: 7...365, step: 1)
                            .accentColor(Color(selectedColor))
                        }
                        .padding(.horizontal)
                    }
                    
                    // Reminder Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Reminder")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        VStack(spacing: 12) {
                            Toggle("Enable Reminder", isOn: $hasReminder)
                            
                            if hasReminder {
                                DatePicker("Reminder Time", selection: $reminderTime, displayedComponents: .hourAndMinute)
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    // Create Button
                    VStack(spacing: 16) {
                        Button(action: addHabit) {
                            HStack {
                                Spacer()
                                Text("Create Habit")
                                    .fontWeight(.semibold)
                                    .font(.title3)
                                Spacer()
                            }
                            .foregroundColor(.white)
                            .padding()
                            .background(Color(selectedColor))
                            .cornerRadius(12)
                        }
                        .disabled(title.isEmpty)
                        .padding(.horizontal)
                    }
                    .padding(.top, 20)
                }
                .padding(.vertical)
            }
            .navigationTitle("New Habit")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
        .frame(minWidth: 500, minHeight: 600)
    }
    
    private func addHabit() {
        let habit = Habit(
            title: title,
            description: description,
            color: selectedColor,
            icon: selectedIcon,
            targetDays: targetDays,
            reminderTime: hasReminder ? reminderTime : nil
        )
        
        habitStore.addHabit(habit)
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
    AddHabitView(habitStore: HabitStore())
}
