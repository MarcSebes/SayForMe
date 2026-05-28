//
//  CustomizeMessagesView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/26/25.
//

import SwiftUI
import SFSymbolsPicker
import WidgetKit

struct CustomizeMessagesView: View {
    @EnvironmentObject var messageStorage: MessageStorage
    @State private var showingAddMessage = false
    @State private var editingMessage: MessageOption?

    var body: some View {
        NavigationStack {
            List {


                // MARK: Message Management Section
                Section(header: Text("Available Messages")) {
                    ForEach(messageStorage.messageOptions) { message in
                        MessageRow(message: message) {
                            editingMessage = message
                        } onDelete: {
                            messageStorage.deleteMessage(withId: message.id)
                        }
                    }
                    .onDelete { indexSet in
                        messageStorage.deleteMessage(at: indexSet)
                    }
                }

            }
            .navigationTitle("Customize Messages")
            .toolbar {
                Button(action: {
                    showingAddMessage = true
                }) {
                    Label("Add Message", systemImage: "plus")
                }
            }
            .sheet(isPresented: $showingAddMessage) {
                EditMessageView()
            }
            .sheet(item: $editingMessage) { message in
                EditMessageView(message: message)
            }
        }
    }
}

#Preview {
    CustomizeMessagesView()
        .environmentObject(MessageStorage())
}
