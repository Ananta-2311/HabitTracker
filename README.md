# Habit Builder - SwiftUI App

A beautiful and intuitive habit tracking app built with SwiftUI that helps users build and maintain daily habits.

## Features

### 🎯 Core Functionality
- **Habit Creation**: Create custom habits with titles, descriptions, and goals
- **Visual Tracking**: Beautiful progress bars and streak counters
- **Daily Completion**: Simple tap-to-complete interface
- **Data Persistence**: All data saved locally using UserDefaults

### 🔥 Streak Logic
- **Current Streak**: Tracks consecutive days of completion
- **Longest Streak**: Records your best performance
- **Smart Calculation**: Handles missed days and restarts appropriately

### 📊 Progress Visualization
- **Animated Progress Bars**: Smooth animations showing completion percentage
- **Calendar Heatmap**: Visual representation of daily activity
- **Statistics Cards**: Key metrics at a glance
- **Color-coded Habits**: Custom colors for easy identification

### 🔔 Push Notifications
- **Daily Reminders**: Set custom reminder times
- **Permission Handling**: Proper notification authorization
- **Smart Scheduling**: Automatic notification management

### ✨ Custom Animations
- **Spring Animations**: Smooth, natural feeling interactions
- **Celebration Effects**: Particle animations for completed habits
- **Pulsing Elements**: Visual feedback for important actions
- **Progress Animations**: Smooth progress bar transitions

## Technical Implementation

### Architecture
- **MVVM Pattern**: Clean separation of concerns
- **ObservableObject**: Reactive data binding
- **SwiftUI Views**: Modern declarative UI
- **UserDefaults**: Simple local storage

### Key Components
- `Habit`: Core data model with streak calculations
- `HabitStore`: ObservableObject managing habit data
- `HabitListView`: Main list interface
- `AddHabitView`: Habit creation form
- `HabitDetailView`: Detailed progress tracking
- `AnimatedProgressView`: Custom animated progress component

### SwiftUI Features Used
- **Timelines**: Automatic UI updates
- **UserDefaults**: Data persistence
- **Custom Animations**: Spring, ease, and custom timing
- **Navigation**: NavigationView and NavigationLink
- **Sheets**: Modal presentations
- **Gestures**: Tap interactions
- **Animations**: Scale, opacity, and position animations

## Getting Started

1. Open the project in Xcode
2. Build and run on iOS Simulator or device
3. Grant notification permissions when prompted
4. Start creating your first habit!

## Usage

1. **Create Habits**: Tap the "+" button to add new habits
2. **Set Goals**: Choose target days and reminder times
3. **Track Progress**: Tap the circle to mark daily completion
4. **View Details**: Tap any habit to see detailed statistics
5. **Edit Habits**: Use the edit button to modify existing habits

## Requirements

- iOS 15.0+
- Xcode 13.0+
- Swift 5.5+

## Learning Outcomes

This project demonstrates:
- SwiftUI declarative programming
- ObservableObject and @Published properties
- Custom animations and transitions
- UserDefaults for data persistence
- Push notification implementation
- MVVM architecture patterns
- Custom view components
- Navigation and modal presentations
