//
//  Functions.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/25/25.
//

import Foundation

// ------------------- //
// Mood Log Functions //
// ------------------- //

func loadMoodLog(from data: Data) -> [MoodEntry] {
    if let decoded = try? JSONDecoder().decode([MoodEntry].self, from: data) {
        return decoded
    }
    return []
}



//Export to JSON (deprecated)
func exportMoodLog(_ moodLog: [MoodEntry]) -> URL? {
    guard let data = try? JSONEncoder().encode(moodLog) else {
        print("❌ Failed to encode mood log")
        return nil
    }

    let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent("MoodLog.json")
    
    do {
        try data.write(to: tempURL)
        print("✅ Mood log written to: \(tempURL)")
        return tempURL
    } catch {
        print("❌ Failed to write mood log: \(error)")
        return nil
    }
}

//Export to CSV
func clearMoodLog() -> Data {
    print("Mood log cleared.")
    return try! JSONEncoder().encode([MoodEntry]())
}

func exportMoodLogCSV(from moodLog: [MoodEntry]) -> String {
    var csv = "Mood,Timestamp\\n"
    let formatter = DateFormatter()
    formatter.dateStyle = .medium
    formatter.timeStyle = .short

    for entry in moodLog {
        let mood = entry.mood.name
        let timestamp = formatter.string(from: entry.timestamp)
        csv += "\"\(mood)\",\"\(timestamp)\"\\n"
    }
    return csv
}





