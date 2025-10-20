//
//  HabitListView.swift
//  AppTry1
//
//  Created by Ananta Aryal on 10/18/25.
//

import SwiftUI

struct HabitListView: View {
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
}

struct HabitRowView: View {
    let habit: Habit
    let habitStore: HabitStore
    @State private var isAnimating = false
    @State private var showCelebration = false
    
    var body: some View {
        HStack {
            // Icon and color with animation
            ZStack {
                Circle()
                    .fill(getColorForName(habit.color))
                    .frame(width: 50, height: 50)
                    .scaleEffect(isAnimating ? 1.1 : 1.0)
                    .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isAnimating)
                
                Image(systemName: habit.icon)
                    .foregroundColor(.white)
                    .font(.title2)
                    .scaleEffect(isAnimating ? 1.2 : 1.0)
                    .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isAnimating)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text(habit.title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(habit.description)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(1)
                
                HStack {
                    StreakFireView(streak: habit.currentStreak)
                    
                    Spacer()
                    
                    Text("\(habit.completedDays.count)/\(habit.targetDays)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                // Mini progress bar
                AnimatedProgressView(
                    progress: habit.progressPercentage,
                    color: getColorForName(habit.color),
                    height: 4
                )
                .frame(height: 4)
            }
            
            Spacer()
            
            HStack(spacing: 12) {
                // Delete button
                Button(action: {
                    habitStore.deleteHabit(habit)
                }) {
                    Image(systemName: "trash")
                        .font(.title3)
                        .foregroundColor(.red)
                }
                .buttonStyle(PlainButtonStyle())
                
                // Completion button with enhanced animation
                Button(action: {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                        habitStore.toggleHabitToday(habit)
                        isAnimating = true
                        
                        if !habit.isCompletedToday {
                            showCelebration = true
                            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                                showCelebration = false
                            }
                        }
                        
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            isAnimating = false
                        }
                    }
                }) {
                    ZStack {
                        Image(systemName: habit.isCompletedToday ? "checkmark.circle.fill" : "circle")
                            .font(.title2)
                            .foregroundColor(habit.isCompletedToday ? .green : .gray)
                            .scaleEffect(isAnimating ? 1.3 : 1.0)
                            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isAnimating)
                        
                        if showCelebration {
                            CelebrationView()
                        }
                    }
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
        .padding(.vertical, 4)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(habit.isCompletedToday ? Color.green.opacity(0.1) : Color.clear)
                .animation(.easeInOut(duration: 0.3), value: habit.isCompletedToday)
        )
    }
}

struct EmptyStateView: View {
    @Binding var showingAddHabit: Bool
    
    var body: some View {
        VStack(spacing: 30) {
            Image(systemName: "target")
                .font(.system(size: 80))
                .foregroundColor(.blue)
            
            VStack(spacing: 12) {
                Text("No Habits Yet")
                    .font(.largeTitle)
                    .fontWeight(.bold)
                
                Text("Start building your daily habits by adding your first one!")
                    .font(.title3)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
                    .padding(.horizontal, 40)
            }
            
            Button(action: { showingAddHabit = true }) {
                HStack {
                    Image(systemName: "plus")
                    Text("Add Your First Habit")
                        .fontWeight(.semibold)
                }
                .foregroundColor(.white)
                .padding(.horizontal, 30)
                .padding(.vertical, 15)
                .background(
                    LinearGradient(
                        colors: [.blue, .purple],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(25)
            }
            .buttonStyle(PlainButtonStyle())
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    HabitListView()
}


fileprivate struct StreakFireView: View {
    let streak: Int
    @State private var isAnimating = false
    var body: some View {
        HStack(spacing: 4) {
            ForEach(0..<min(streak, 5), id: \.self) { index in
                Image(systemName: "flame.fill")
                    .foregroundColor(.orange)
                    .font(.caption)
                    .scaleEffect(isAnimating ? 1.2 : 1.0)
                    .animation(
                        .easeInOut(duration: 0.5)
                        .delay(Double(index) * 0.1)
                        .repeatForever(autoreverses: true),
                        value: isAnimating
                    )
            }
            if streak > 5 {
                Text("+\(streak - 5)")
                    .font(.caption)
                    .foregroundColor(.orange)
            }
        }
        .onAppear { isAnimating = true }
    }
}

fileprivate struct CelebrationView: View {
    @State private var particles: [Particle] = []
    var body: some View {
        ZStack {
            ForEach(particles) { particle in
                Circle()
                    .fill(particle.color)
                    .frame(width: particle.size, height: particle.size)
                    .position(particle.position)
                    .opacity(particle.opacity)
            }
        }
        .onAppear { createParticles() }
    }
    private func createParticles() {
        let colors: [Color] = [.red, .orange, .yellow, .green, .blue, .purple]
        for i in 0..<20 {
            let particle = Particle(
                id: i,
                position: CGPoint(x: 200, y: 200),
                color: colors.randomElement() ?? .blue,
                size: Double.random(in: 4...8),
                opacity: 1.0
            )
            particles.append(particle)
            withAnimation(.easeOut(duration: 2.0).delay(Double(i) * 0.05)) {
                particles[i].position = CGPoint(
                    x: Double.random(in: 100...300),
                    y: Double.random(in: 100...300)
                )
                particles[i].opacity = 0
            }
        }
    }
}

fileprivate struct Particle: Identifiable {
    let id: Int
    var position: CGPoint
    let color: Color
    let size: Double
    var opacity: Double
}

private func getColorForName(_ name: String) -> Color {
    switch name {
    case "blue": return .blue
    case "red": return .red
    case "green": return .green
    case "orange": return .orange
    case "purple": return .purple
    case "pink": return .pink
    case "yellow": return .yellow
    case "indigo": return .indigo
    default: return .blue
    }
}
