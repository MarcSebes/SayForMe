//
//  SayForMeApp.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/22/25.
//

import SwiftUI

@main

struct SayForMeApp: App {
    @StateObject private var contactManager = ContactManager()
    @StateObject private var moodManager = MoodManager()
    @StateObject private var tileThemeManager  = TileThemeManager()
    @StateObject private var messageStorage = MessageStorage()
    @AppStorage("hasCompletedOnboarding") private var hasCompletedOnboarding = false
    @State private var selectedMessage: String = ""
    
    
    var body: some Scene {

        WindowGroup {
            Group {
                if hasCompletedOnboarding {
                    MainView()
                        .environmentObject(contactManager)
                        .environmentObject(moodManager)
                        .environmentObject(tileThemeManager)
                        .environmentObject(messageStorage)
                        .onOpenURL { url in
                            handleDeepLink(url)
                        }
                } else {
                    OnboardingView(hasCompletedOnboarding: $hasCompletedOnboarding)
                        .environmentObject(contactManager)
                        .environmentObject(moodManager)
                        .environmentObject(tileThemeManager)
                        .environmentObject(messageStorage)
                }
            }// Group
            .onAppear {
                print("🧭 App launched. hasCompletedOnboarding = \(hasCompletedOnboarding)")
            }
            
        } //WindowGroup
        
    }
    func handleDeepLink(_ url: URL) {
        guard url.scheme == "sayforme" else { return }

        if url.host == "send",
           let components = URLComponents(url: url, resolvingAgainstBaseURL: true) {

            let queryItems = components.queryItems ?? []

            let text = queryItems.first(where: { $0.name == "text" })?.value
            let category = queryItems.first(where: { $0.name == "category" })?.value

            if let text = text {
                DeepLinkRouter.shared.triggeredMessage = text
                DeepLinkRouter.shared.triggeredCategory = category
            }
        }
    }
}
