//
//  HabitStore.swift
//  AppTry1
//
//  Created by Ananta Aryal on 10/18/25.
//

import Foundation
import Combine
import UserNotifications

class HabitStore: ObservableObject {
    @Published var habits: [Habit] = []
    
    private let userDefaults = UserDefaults.standard
    private let habitsKey = "SavedHabits"
    private let notificationsAllowedKey = "NotificationsAllowed"
    private var notificationsAllowed: Bool {
        UserDefaults.standard.bool(forKey: notificationsAllowedKey)
    }
    
    init() {
        loadHabits()
        requestNotificationPermission()
    }
    
    func addHabit(_ habit: Habit) {
        habits.append(habit)
        saveHabits()
        scheduleNotification(for: habit)
    }
    
    func updateHabit(_ habit: Habit) {
        if let index = habits.firstIndex(where: { $0.id == habit.id }) {
            habits[index] = habit
            saveHabits()
            scheduleNotification(for: habit)
        }
    }
    
    func deleteHabit(_ habit: Habit) {
        habits.removeAll { $0.id == habit.id }
        saveHabits()
        cancelNotification(for: habit)
    }
    
    func toggleHabitToday(_ habit: Habit) {
        if let index = habits.firstIndex(where: { $0.id == habit.id }) {
            habits[index].toggleToday()
            saveHabits()
        }
    }
    
    private func saveHabits() {
        if let encoded = try? JSONEncoder().encode(habits) {
            userDefaults.set(encoded, forKey: habitsKey)
        }
    }
    
    private func loadHabits() {
        if let data = userDefaults.data(forKey: habitsKey),
           let decoded = try? JSONDecoder().decode([Habit].self, from: data) {
            habits = decoded
        }
    }
    
    private func requestNotificationPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { [weak self] granted, error in
            if let error = error {
                print("Notification permission error: \(error)")
            }
            UserDefaults.standard.set(granted, forKey: self?.notificationsAllowedKey ?? "NotificationsAllowed")
            print("Notification authorization granted: \(granted)")
        }
    }
    
    private func scheduleNotification(for habit: Habit) {
        guard let reminderTime = habit.reminderTime, habit.isActive else { return }
        guard notificationsAllowed else {
            print("Notifications not allowed. Skipping scheduling for: \(habit.title)")
            return
        }
        
        let content = UNMutableNotificationContent()
        content.title = "Habit Reminder"
        content.body = "Don't forget to complete: \(habit.title)"
        content.sound = .default
        
        let calendar = Calendar.current
        let components = calendar.dateComponents([.hour, .minute], from: reminderTime)
        
        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: true)
        let request = UNNotificationRequest(identifier: habit.id.uuidString, content: content, trigger: trigger)
        
        UNUserNotificationCenter.current().add(request) { error in
            if let error = error {
                print("Notification scheduling error: \(error)")
            }
        }
    }
    
    private func cancelNotification(for habit: Habit) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(withIdentifiers: [habit.id.uuidString])
    }
}

