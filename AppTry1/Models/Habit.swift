//
//  Habit.swift
//  AppTry1
//
//  Created by Ananta Aryal on 10/18/25.
//

import Foundation

struct Habit: Identifiable, Codable {
    let id = UUID()
    var title: String
    var description: String
    var color: String
    var icon: String
    var targetDays: Int
    var completedDays: [Date]
    var reminderTime: Date?
    var isActive: Bool
    
    var currentStreak: Int {
        guard !completedDays.isEmpty else { return 0 }
        
        let sortedDays = completedDays.sorted(by: >)
        var streak = 0
        var currentDate = Calendar.current.startOfDay(for: Date())
        
        for day in sortedDays {
            let dayStart = Calendar.current.startOfDay(for: day)
            if dayStart == currentDate {
                streak += 1
                currentDate = Calendar.current.date(byAdding: .day, value: -1, to: currentDate)!
            } else if dayStart < currentDate {
                break
            }
        }
        
        return streak
    }
    
    var longestStreak: Int {
        guard !completedDays.isEmpty else { return 0 }
        
        let sortedDays = completedDays.sorted()
        var maxStreak = 0
        var currentStreak = 1
        
        for i in 1..<sortedDays.count {
            let daysBetween = Calendar.current.dateComponents([.day], from: sortedDays[i-1], to: sortedDays[i]).day ?? 0
            if daysBetween == 1 {
                currentStreak += 1
            } else {
                maxStreak = max(maxStreak, currentStreak)
                currentStreak = 1
            }
        }
        
        return max(maxStreak, currentStreak)
    }
    
    var progressPercentage: Double {
        guard targetDays > 0 else { return 0 }
        return min(Double(completedDays.count) / Double(targetDays), 1.0)
    }
    
    var isCompletedToday: Bool {
        let today = Calendar.current.startOfDay(for: Date())
        return completedDays.contains { Calendar.current.isDate($0, inSameDayAs: today) }
    }
    
    mutating func toggleToday() {
        let today = Calendar.current.startOfDay(for: Date())
        
        if let index = completedDays.firstIndex(where: { Calendar.current.isDate($0, inSameDayAs: today) }) {
            completedDays.remove(at: index)
        } else {
            completedDays.append(today)
        }
    }
    
    init(title: String, description: String = "", color: String = "blue", icon: String = "star.fill", targetDays: Int = 30, reminderTime: Date? = nil) {
        self.title = title
        self.description = description
        self.color = color
        self.icon = icon
        self.targetDays = targetDays
        self.completedDays = []
        self.reminderTime = reminderTime
        self.isActive = true
    }
}
