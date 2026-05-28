//
//  ProfileView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/24/25.
//

import SwiftUI
import WidgetKit

struct ProfileView: View {
    @EnvironmentObject var moodManager: MoodManager
    @EnvironmentObject var contactManager: ContactManager
    @EnvironmentObject var themeManager: TileThemeManager
    @EnvironmentObject var messageStorage: MessageStorage

    var body: some View {
        NavigationStack {
            Form {
                Section(header: Text("Setup")) {
                    NavigationLink("Customize Messages") {
                        CustomizeMessagesView()
                    }

                    NavigationLink("Manage Contacts") {
                        CustomizeContactsView()
                    }
                    .id(contactManager.selectedContact?.id ?? UUID())
                    NavigationLink("Widget Settings") {
                        WidgetSettingsView()
                    }
                }
                

                Section(header: Text("Preferences")) {
                    NavigationLink("Theme") {
                        TileThemeSelectionView()
                    }
                    
                    NavigationLink("Onboarding Tour") {
                        OnboardingView(hasCompletedOnboarding: .constant(false))
                    }
                }

                Section(header: Text("Data Management")) {
                    Button(role: .destructive) {
                        moodManager.clearMoodLog()
                        print("Mood log cleared from settings.")
                    } label: {
                        Label("Clear Mood History", systemImage: "trash")
                    }
                    Button(role: .destructive) {
                        messageStorage.resetToDefaultMessages()
                    } label: {
                        Label("Reset to Default Messages", systemImage: "arrow.counterclockwise")
                    }
                    NavigationLink("Sent Messages History") {
                        SentMessagesView()
                    }
                    NavigationLink("Mood History") {
                        MoodHistoryView()
                    }
                    
                }
            }
            .navigationBarTitle("Settings")
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(MoodManager.preview)
        .environmentObject(ContactManager())
        .environmentObject(TileThemeManager())
        .environmentObject(MessageStorage())
}
