//
//  MoodManager.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/26/25.
//

import SwiftUI

class MoodManager: ObservableObject {
    @Published var selectedMood: Mood? = nil
    @Published var moodLog: [MoodEntry] = []

    @AppStorage(StorageKeys.selectedMood) private var storedMoodData: Data = Data()
    @AppStorage(StorageKeys.moodLog) private var storedMoodLogData: Data = Data()


    init() {
        loadSelectedMood()
        loadMoodLog()
    }
    
    let moods: [Mood] = [
        Mood(name: "Happy", icon: "face.smiling.fill", color: Color(hex: "#ffd60a"), iconColor: Color(hex: "fff3b0"), circleID: 1), //green
        Mood(name: "OK", icon: "leaf.fill", color: Color(hex: "#37c75a"), iconColor: Color(hex: "bcecc8"), circleID: 2),  // green
        Mood(name: "Sad", icon: "cloud.rain.fill", color: Color(hex: "31ade6"), iconColor: Color(hex: "bbe4f6"), circleID: 3),  // pale blue
        Mood(name: "Angry", icon: "flame.fill", color: Color(hex: "#ff9500"), iconColor: Color(hex: "ffdcac"), circleID: 4),  // pink
        Mood(name: "Stress", icon: "bolt.fill", color: Color(hex: "#000000"), iconColor: .white, circleID: 5)  // black
    ]
    /*
    CircleButtonColorPalette(background: Color(hex: "ff9500"), ring: Color(hex: "ffdcac"), id: 1), // Orange
    CircleButtonColorPalette(background: Color(hex: "af53dd"), ring: Color(hex: "e6c6f4"), id: 2), // Purple
    CircleButtonColorPalette(background: Color(hex: "31ade6"), ring: Color(hex: "bbe4f6"), id: 3), // Blue
    CircleButtonColorPalette(background: Color(hex: "37c75a"), ring: Color(hex: "bcecc8"),id: 4),  // Green
    CircleButtonColorPalette(background: Color(hex: "ff9500"), ring: Color(hex: "ffdcac"), id: 5), // Orange
    */
    
    
    
    
    
    
    
    /*
     TileColorPalette(background: Color(hex: "fbe2db"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: true), // Pink
     TileColorPalette(background: Color(hex: "e8eeee"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false),  // Pale Blue
    TileColorPalette(background: Color(hex: "f3f2e7"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false),  // Pale Yellow
     TileColorPalette(background: Color(hex: "d3e4dc"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false),  // Green
     TileColorPalette(background: Color(hex: "ebe6e8"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false),  // Purple
     TileColorPalette(background: Color(hex: "f2edce"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false)  // Yellow

    
    
    
    let oldmoods: [Mood] = [
        Mood(name: "Happy", icon: "face.smiling.fill", color: Color(hex: "#FF2D55")),
        Mood(name: "OK", icon: "leaf.fill", color: Color(hex: "#34C759")),
        Mood(name: "Sad", icon: "cloud.rain.fill", color: Color(hex: "#007AFF")),
        Mood(name: "Angry", icon: "flame.fill", color: Color(hex: "#FF3B30")),
        Mood(name: "Stressed", icon: "bolt.fill", color: Color(hex: "#000000"))
    ]
     */
    // MARK: - Mood Selection

    func selectMood(_ mood: Mood) {
        selectedMood = mood
        saveSelectedMood()
        logMood(mood)
    }

    // MARK: - Mood Logging

    func logMood(_ mood: Mood) {
        let newEntry = MoodEntry(mood: mood)
        print("Mood Logged: \(newEntry)")
        moodLog.append(newEntry)
        saveMoodLog()
    }

    func clearMoodLog() {
        moodLog.removeAll()
        saveMoodLog()
    }

    // MARK: - Persistence

    func loadMoodLog() {
        if let decoded = try? JSONDecoder().decode([MoodEntry].self, from: storedMoodLogData) {
            moodLog = decoded
        }
    }

    func loadSelectedMood() {
        if let decoded = try? JSONDecoder().decode(Mood.self, from: storedMoodData) {
            selectedMood = decoded
        }
    }

    func saveMoodLog() {
        if let encoded = try? JSONEncoder().encode(moodLog) {
            storedMoodLogData = encoded
        }
    }

    func saveSelectedMood() {
        if let encoded = try? JSONEncoder().encode(selectedMood) {
            storedMoodData = encoded
        }
    }

}

extension MoodManager {
    static var preview: MoodManager {
        let manager = MoodManager()
        manager.selectedMood = manager.moods.first
        manager.moodLog = [
            MoodEntry(mood: manager.moods[0], timestamp: Date()),
            MoodEntry(mood: manager.moods[1], timestamp: Date().addingTimeInterval(-3600))
        ]
        return manager
    }
}
