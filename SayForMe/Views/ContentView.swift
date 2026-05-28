//
//  ContentView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/22/25.
//
import SwiftUI
import MessageUI


struct MessagePayload: Identifiable {
    let id = UUID()
    let recipient: String
    let message: String
}

struct ContentView: View {
    @EnvironmentObject var themeManager: ThemeManager
    @EnvironmentObject var contactManager: ContactManager
    @EnvironmentObject var moodManager: MoodManager
    @EnvironmentObject var messageStorage: MessageStorage

    @State private var selectedMessage: String = ""
    @State private var showingSimulatedAlert = false
    @State private var messagePayload: MessagePayload?
    @StateObject private var deepLinkRouter = DeepLinkRouter.shared
    @State private var didHandleDeepLink = false


    var body: some View {
        let palette = themeManager.currentTheme.colors

        NavigationStack {
            VStack {
                ScrollView {
                    // Message Buttons
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                        ForEach(Array(messageStorage.messageOptions.enumerated()), id: \.element.id) { index, option in
                            let paletteColor = palette[index % palette.count]

                            MindfulButton(
                                icon: option.icon,
                                title: option.text,
                                backgroundColor: paletteColor.color,
                                foregroundColor: .primary
                            )
                            {
                                selectedMessage = option.text
                                if let recipient = contactManager.selectedContact, MFMessageComposeViewController.canSendText() {
                                    print("Selected message: \(selectedMessage)")
                                    messagePayload = MessagePayload(
                                        recipient: recipient.phoneNumber,
                                        message: "\(option.category): \(option.text)"
                                    )
                                    
                                    messageStorage.logSentMessage(text: option.text, recipient: recipient.phoneNumber)

                                } else {
                                    print("Cannot send message or no recipient selected. \(option.category): \(option.text)")
                                    showingSimulatedAlert = true
                                }
                            }
                        }

                    }
                    .padding()

                    // Mood Tracking Section
                    MoodView()
                }
                .onAppear {
                    //this is here just in case .onChange doesn't work
                    if !didHandleDeepLink,
                       let text = deepLinkRouter.triggeredMessage,
                       let recipient = contactManager.selectedContact,
                       MFMessageComposeViewController.canSendText() {

                        let category = deepLinkRouter.triggeredCategory ?? "General"

                        messagePayload = MessagePayload(
                            recipient: recipient.phoneNumber,
                            message: "\(category): \(text)"
                        )
print("Run from onAppear")
                        messageStorage.logSentMessage(text: text, recipient: recipient.phoneNumber)
                        // Clear it after handling
                        deepLinkRouter.triggeredMessage = nil
                        deepLinkRouter.triggeredCategory = nil
                        didHandleDeepLink = true
                    }
                }
            }
            .navigationBarTitle("Send Message")
                        .sheet(item: $messagePayload) { payload in
                            MessageComposer(recipient: payload.recipient, body: payload.message)
                        }
                        .alert("Message could not be sent", isPresented: $showingSimulatedAlert) {
                            Button("OK", role: .cancel) { }
                        } message: {
                            Text("Please ensure a recipient is selected and your device can send messages.")
                        }
                        .onChange(of: deepLinkRouter.triggeredMessage) { oldValue, newValue in
                            guard let text = newValue,
                                  let recipient = contactManager.selectedContact,
                                  MFMessageComposeViewController.canSendText() else {
                                return
                            }

                            let category = deepLinkRouter.triggeredCategory ?? "General"

                            messagePayload = MessagePayload(
                                recipient: recipient.phoneNumber,
                                message: "\(category) – \(text)"
                            )
                            print("Run from onChange")
                            messageStorage.logSentMessage(text: text, recipient: recipient.phoneNumber)

                            // Reset
                            deepLinkRouter.triggeredMessage = nil
                            deepLinkRouter.triggeredCategory = nil
                        }
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(MoodManager.preview)
        .environmentObject(ContactManager())
        .environmentObject(ThemeManager())
        .environmentObject(MessageStorage())
}

