//
//  SentMessagesView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/27/25.
//

import SwiftUI

struct SentMessagesView: View {
    @EnvironmentObject var messageStorage: MessageStorage

    var body: some View {
        NavigationStack {
            List {
                if messageStorage.sentMessages.isEmpty {
                    VStack(spacing: 12) {
                        Spacer()
                        Image(systemName: "paperplane")
                            .font(.system(size: 48))
                            .foregroundColor(.gray)
                        Text("No messages sent yet")
                            .font(.headline)
                            .foregroundColor(.secondary)
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                } else {
                    ForEach(messageStorage.sentMessages.sorted(by: { $0.timestamp > $1.timestamp })) { entry in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(entry.text)
                                .font(.headline)
                            Text("To: \(entry.recipient)")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                            Text(entry.timestamp.formatted(date: .abbreviated, time: .shortened))
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Sent Messages")
        }
    }
}

#Preview {
    let storage = MessageStorage()
    storage.sentMessages = [
        SentMessageEntry(text: "Test Message", recipient: "555-1234", timestamp: Date()),
        SentMessageEntry(text: "Another Message", recipient: "555-5678", timestamp: Date().addingTimeInterval(-3600))
    ]
    return SentMessagesView()
        .environmentObject(storage)
}

