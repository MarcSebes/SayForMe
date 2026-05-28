//
//  EditMessageView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/26/25.
//

import SwiftUI
import SFSymbolsPicker

struct EditMessageView: View {
    @Environment(\.dismiss) private var dismiss

    @EnvironmentObject var messageStorage: MessageStorage
    var message: MessageOption? = nil

    @State private var messageText: String = ""
    @State private var messageCategory: String = ""
    @State private var messageIcon: String = "message.fill"
    @State private var isShowingSymbolPicker = false

    var isEditing: Bool {
        message != nil
    }

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Message Details")) {
                    TextField("Message Text", text: $messageText)
                    TextField("Message Category", text: $messageCategory)

                    Button {
                        isShowingSymbolPicker = true
                    } label: {
                        HStack {
                            Image(systemName: messageIcon)
                                .foregroundColor(.primary)
                                .font(.title2)
                            Text(messageIcon)
                                .foregroundColor(.gray)
                        }
                    }
                    .sheet(isPresented: $isShowingSymbolPicker) {
                        SymbolsPicker(selection: $messageIcon, title: "Select an Icon", autoDismiss: true)
                    }
                }
            }
            .navigationTitle(isEditing ? "Edit Message" : "Add Message")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let lowercaseIcon = messageIcon.lowercased()
                        if isEditing, let id = message?.id {
                            let updatedMessage = MessageOption(id: id, text: messageText, category: messageCategory, icon: lowercaseIcon)
                            messageStorage.updateMessage(message: updatedMessage)
                        } else {
                            let newMessage = MessageOption(text: messageText, category: messageCategory, icon: lowercaseIcon)
                            messageStorage.addMessage(newMessage)
                        }
                        dismiss()
                    }
                    .disabled(messageText.isEmpty || messageCategory.isEmpty)
                }
            }
            .onAppear {
                if let message = message {
                    messageText = message.text
                    messageCategory = message.category
                    messageIcon = message.icon
                }
            }
        }
    }
}

#Preview {
    EditMessageView(message: MessageOption(text: "Test Message", category: "General", icon: "star.fill"))
        .environmentObject(MessageStorage())
}
