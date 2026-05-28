//
//  ButtonView.swift
//  SayForMe
//
//  Created by Marc Sebes on 4/2/25.
//

import SwiftUI
import MessageUI


struct Temp2MessagePayload: Identifiable {
    let id = UUID()
    let recipient: String
    let message: String
}

struct Button2View: View {
    @EnvironmentObject var themeManager: TileThemeManager
    @EnvironmentObject var contactManager: ContactManager
    @EnvironmentObject var moodManager: MoodManager
    @EnvironmentObject var messageStorage: MessageStorage

    @State private var selectedMessage: String = ""
    @State private var showingSimulatedAlert = false
    @State private var messagePayload: Temp2MessagePayload?
    @StateObject private var deepLinkRouter = DeepLinkRouter.shared
    @State private var didHandleDeepLink = false
    @State private var showMoodView = false

    private func messageTileView(for index: Int, options: [MessageOption]) -> some View {
        let option = options[index]
        let palette = paletteForMessage(at: index, option: option)

        return MessageTileView(index: index, option: option, palette: palette) {
            handleMessageTap(option: option)
        }
    }
    
    
    struct MessageTileView: View {
        let index: Int
        let option: MessageOption
        let palette: TileColorPalette
        let action: () -> Void
        


        var body: some View {
         
            
            ZStack(alignment: .topTrailing) {
                TileButton(
                    icon: option.icon,
                    title: option.text,
                    backgroundColor: palette.background,
                    iconColor: palette.iconColor,
                    textColor: palette.textColor,
                    action: action
                )


                if option.urgent ?? false {
                    Image(systemName: "exclamationmark.circle.fill")
                        .font(.title)
                        .foregroundColor(.white)
                        .background(palette.iconColor)
                        .clipShape(Circle())
                        .offset(x: -6, y: 6)
                }
            }

        }
    }

    private func handleMessageTap(option: MessageOption) {
        selectedMessage = option.text

        if let recipient = contactManager.selectedContact,
           MFMessageComposeViewController.canSendText() {
            print("Selected message: \(selectedMessage)")
            messagePayload = Temp2MessagePayload(
                recipient: recipient.phoneNumber,
                message: "\(option.category): \(option.text)"
            )
            messageStorage.logSentMessage(text: option.text, recipient: recipient.phoneNumber)
        } else {
            print("Cannot send message or no recipient selected. \(option.category): \(option.text)")
            showingSimulatedAlert = true
        }
    }
    

    private func paletteForMessage(at index: Int, option: MessageOption) -> TileColorPalette {
        let palettes = themeManager.currentTileTheme.colors

        let regularPalettes = palettes.filter { !$0.isUrgent }
        let urgentPalettes = palettes.filter { $0.isUrgent }

        if option.urgent ?? false, let urgent = urgentPalettes.first {
            return urgent
        } else {
            return regularPalettes[safe: index % regularPalettes.count] ?? palettes.first!
        }
    }



    var body: some View {
        ZStack {
                NavigationStack {
                    VStack {
                        ScrollView {
                            //Subtitle
                            // Message Buttons
                            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 10) {
                                let sortedOptions = messageStorage.messageOptions
                                    .sorted { ($0.urgent ?? false) && !($1.urgent ?? false) }
                                
                                ForEach(0..<sortedOptions.count, id: \.self) { index in
                                    messageTileView(for: index, options: sortedOptions)
                                }
                                
                                
                                
                            }
                            .padding()
                            
                        }
                        .onAppear {
                            //this is here just in case .onChange doesn't work
                            if !didHandleDeepLink,
                               let text = deepLinkRouter.triggeredMessage,
                               let recipient = contactManager.selectedContact,
                               MFMessageComposeViewController.canSendText() {
                                
                                let category = deepLinkRouter.triggeredCategory ?? "General"
                                
                                messagePayload = Temp2MessagePayload(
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
                        
                        // Mood Tracking Section
                        .safeAreaInset(edge: .bottom, spacing: 20) {
                            
                            SimpleCircleButton(icon:"face.smiling.fill", backgroundColor:Color("AccentColorGreen").toHex!, ringColor:Color("GreenRing").toHex!, iconColor: Color("GreenText").toHex!)
                            {
                                withAnimation(.spring()) {
                                    showMoodView = true
                                }
                            }
                        }
                    }
                    .navigationBarTitle("Home")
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
                        
                        messagePayload = Temp2MessagePayload(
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
            if showMoodView {
                Color.black.opacity(0.9)
                       .ignoresSafeArea()
                       .onTapGesture {
                           withAnimation {
                               showMoodView = false
                           }
                       }

                VStack {
                    Spacer()
                    MoodView {
                        showMoodView = false
                    }
                    .frame(height: 130) // formerly 180
                    .background(Color.white)
                    .cornerRadius(24)
                    .padding(.bottom, 25)
                }
                   .zIndex(1)
               }
        }
}


#Preview {
    Button2View()
        .environmentObject(MoodManager.preview)
        .environmentObject(ContactManager())
        .environmentObject(TileThemeManager())
        .environmentObject(MessageStorage())
}
