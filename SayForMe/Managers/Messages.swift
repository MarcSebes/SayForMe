//
//  Messages.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/22/25.
//

import SwiftUI
import Combine
import WidgetKit

struct SentMessageEntry: Identifiable, Codable {
    var id: UUID = UUID()
    let text: String
    let recipient: String
    let timestamp: Date
}

class MessageStorage: ObservableObject {
    @Published var messageOptions: [MessageOption] = []
    @Published var isLoading = false

    @Published var sentMessages: [SentMessageEntry] = [] {
        didSet {
            saveSentMessages()
        }
    }

    private let messagesKey = "savedMessages"
    private let sentMessagesKey = "SentMessagesKey"

    init() {
        loadSavedMessages()
        loadSentMessages()
        loadWidgetMessages()
    }

    func loadSavedMessages() {
        isLoading = true

        if let savedData = UserDefaults.standard.data(forKey: messagesKey) {
            do {
                let savedMessages = try JSONDecoder().decode([MessageOption].self, from: savedData)
                messageOptions = savedMessages
            } catch {
                print("Error decoding saved messages: \(error)")
                messageOptions = getDefaultMessages()
            }
        } else {
            messageOptions = getDefaultMessages()
        }

        isLoading = false
    }

    func saveMessages() {
        DispatchQueue.global(qos: .background).async {
            do {
                let data = try JSONEncoder().encode(self.messageOptions)
                DispatchQueue.main.async {
                    UserDefaults.standard.setValue(data, forKey: self.messagesKey)
                }
            } catch {
                print("Error saving messages: \(error)")
            }
        }
    }

    func addMessage(_ message: MessageOption) {
        messageOptions.append(message)
        saveMessages()
    }

    func deleteMessage(at indexSet: IndexSet) {
        messageOptions.remove(atOffsets: indexSet)
        saveMessages()
    }

    func deleteMessage(withId id: UUID) {
        if let index = messageOptions.firstIndex(where: { $0.id == id }) {
            messageOptions.remove(at: index)
            saveMessages()
        }
    }

    func updateMessage(message: MessageOption) {
        if let index = messageOptions.firstIndex(where: { $0.id == message.id }) {
            messageOptions[index] = message
            saveMessages()
        }
    }
    
    func resetToDefaultMessages() {
        messageOptions = getDefaultMessages()
        saveMessages()
    }
    
    func logSentMessage(text: String, recipient: String) {
        let entry = SentMessageEntry(text: text, recipient: recipient, timestamp: Date())
        sentMessages.append(entry)
    }
    


    private func saveSentMessages() {
        do {
            let data = try JSONEncoder().encode(sentMessages)
            UserDefaults.standard.set(data, forKey: sentMessagesKey)
        } catch {
            print("Failed to save sent messages: \(error)")
        }
    }

    private func loadSentMessages() {
        guard let data = UserDefaults.standard.data(forKey: sentMessagesKey) else { return }
        do {
            sentMessages = try JSONDecoder().decode([SentMessageEntry].self, from: data)
        } catch {
            print("Failed to load sent messages: \(error)")
        }
    }

    private func getDefaultMessages() -> [MessageOption] {
        return [
            MessageOption(text: "Struggling", category: "HELP", icon: "brain.head.profile", urgent: true),
            MessageOption(text: "RSD", category: "HELP", icon: "figure.run", urgent: true),
            MessageOption(text: "Too Bright", category: "HELP", icon: "lightbulb.slash"),
            MessageOption(text: "Too Loud", category: "HELP", icon: "speaker.slash"),
            MessageOption(text: "Clothes", category: "HELP", icon: "tshirt"),
            MessageOption(text: "Medicine", category: "HELP", icon: "pill"),
            MessageOption(text: "Food", category: "HELP", icon: "cart"),
            MessageOption(text: "Bored", category: "HELP", icon: "circle.badge.questionmark"),
            MessageOption(text: "Happy", category: "GOOD NEWS", icon: "dog.fill")
        ]
    }
    
    // MARK - Widget Messsage Configuration
    @Published var widgetMessages: [MessageOption] = [] {
        didSet {
            saveWidgetMessages()
        }
    }

    private let widgetMessagesKey = "widgetMessages"

    func loadWidgetMessages() {
        guard let data = UserDefaults(suiteName: "group.com.marcsebes.sayforme")?
            .data(forKey: widgetMessagesKey),
              let decoded = try? JSONDecoder().decode([MessageOption].self, from: data) else {
            return
        }
        widgetMessages = decoded
    }

    func saveWidgetMessages() {
        if let data = try? JSONEncoder().encode(widgetMessages) {
            UserDefaults(suiteName: "group.com.marcsebes.sayforme")?
                .set(data, forKey: widgetMessagesKey)

            WidgetCenter.shared.reloadAllTimelines()
        }
    }

    
    
    
}

