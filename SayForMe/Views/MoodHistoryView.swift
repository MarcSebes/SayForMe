//
//  MoodHistoryView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/25/25.
//

import SwiftUI

struct MoodHistoryView: View {
    @EnvironmentObject var moodManager: MoodManager
    @State private var exportURL: URL? = nil
    @State private var showExportToast = false
    @State private var exportedFile: ExportedFile? = nil
    
    struct ExportedFile: Identifiable {
        let id = UUID()
        let url: URL
    }
 
    var body: some View {
        NavigationStack {
            Group {
                if moodManager.moodLog.isEmpty {
                    VStack(spacing: 16) {
                        Image(systemName: "waveform.path.ecg")
                            .font(.system(size: 40))
                            .foregroundColor(.gray)
                        
                        Text("No mood entries yet.")
                            .font(.headline)
                            .foregroundColor(.gray)
                        
                        Text("Start tracking your mood by tapping one of the mood buttons.")
                            .font(.subheadline)
                            .multilineTextAlignment(.center)
                            .foregroundColor(.secondary)
                            .padding(.horizontal)
                    }
                    .padding(.top, 60)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else {
                    List(moodManager.moodLog.sorted(by: { $0.timestamp > $1.timestamp })) { entry in
                        HStack {
                            Circle()
                                .fill(entry.mood.color)
                                .frame(width: 16, height: 16)
                            
                            Text(entry.mood.name)
                            Spacer()
                            Text(entry.timestamp.formatted(date: .abbreviated, time: .shortened))
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                    }
                }
            }
            .navigationTitle("Mood History")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        let csvString = exportMoodLogCSV(from: moodManager.moodLog)
                        let exportPath = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first!
                            .appendingPathComponent("MoodLog.csv")

                        do {
                            try csvString.write(to: exportPath, atomically: true, encoding: .utf8)
                            DispatchQueue.main.async {
                                exportedFile = ExportedFile(url: exportPath)
                            }

                            DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
                                showExportToast = true
                                DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
                                    showExportToast = false
                                }
                            }
                        } catch {
                            print("❌ Error writing file: \(error)")
                        }
                    } label: {
                        Image(systemName: "square.and.arrow.up")
                            .imageScale(.large)
                    }
                    .accessibilityLabel("Export Mood Log")
                    .disabled(moodManager.moodLog.isEmpty)
                }
            }
        }
        .sheet(item: $exportedFile, onDismiss: {
            exportedFile = nil
        }) { item in
            ShareSheet(activityItems: [item.url])
        }
        .overlay(
            Group {
                if showExportToast {
                    Text("Mood log exported ✅")
                        .font(.caption)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 10)
                        .background(.ultraThinMaterial)
                        .cornerRadius(12)
                        .shadow(radius: 4)
                        .transition(.opacity.combined(with: .move(edge: .bottom)))
                        .zIndex(1)
                        .padding(.bottom, 50)
                }
            },
            alignment: .bottom
        )
    }
}


#Preview {
    MoodHistoryView()
        .environmentObject(MoodManager())
}
