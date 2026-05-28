//
//  WidgetSettingsView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/30/25.
//

import SwiftUI
import WidgetKit

struct WidgetSettingsView: View {
    @EnvironmentObject var messageStorage: MessageStorage
    @State private var selectedLayoutStyle: String = UserDefaults(suiteName: "group.com.marcsebes.sayforme")?.string(forKey: "widgetLayoutStyle") ?? "grid"
    var onboardingMode: Bool = false

    var body: some View {
        List {
            Section(header: Text("Select up to 4 Messages")) {
                ForEach(messageStorage.messageOptions) { message in
                    HStack {
                        Label(message.text, systemImage: message.icon)
                        Spacer()
                        if messageStorage.widgetMessages.contains(where: {
                            $0.text == message.text && $0.category == message.category
                        }) {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.accentColor)
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        withAnimation {
                            print("You Tapped")
                             toggleWidgetSelection(for: message)
                         }
                    }
                }
            }
            Section(header: Text("Widget Layout")) {
                Picker("Widget Layout", selection: $selectedLayoutStyle) {
                    Text("Grid").tag("grid")
                    Text("Circular").tag("circular")
                }
                .pickerStyle(.segmented)
                
            }
            .onChange(of: selectedLayoutStyle) {
                let sharedDefaults = UserDefaults(suiteName: "group.com.marcsebes.sayforme")
                sharedDefaults?.set(selectedLayoutStyle, forKey: "widgetLayoutStyle")
                WidgetCenter.shared.reloadAllTimelines()
               
                
            }
            .onAppear {
                guard onboardingMode else { return }

                // Apply default widget layout
                selectedLayoutStyle = "circular"
                UserDefaults(suiteName: "group.com.marcsebes.sayforme")?
                    .set("circular", forKey: "widgetLayoutStyle")

                // Apply default widget messages
                let defaults = ["Struggling", "Clothes Help", "Food Help", "Happy"]
                let selected = messageStorage.messageOptions.filter { defaults.contains($0.text) }
                messageStorage.widgetMessages = Array(selected.prefix(4))

                if let data = try? JSONEncoder().encode(messageStorage.widgetMessages) {
                    UserDefaults(suiteName: "group.com.marcsebes.sayforme")?
                        .set(data, forKey: "widgetMessages")
                }

                WidgetCenter.shared.reloadAllTimelines()
            }

        }
        .navigationTitle("Widget Settings")
    }

    private func toggleWidgetSelection(for message: MessageOption) {
        let sharedDefaults = UserDefaults(suiteName: "group.com.marcsebes.sayforme")

        if let index = messageStorage.widgetMessages.firstIndex(where: {
            $0.text == message.text && $0.category == message.category
        }) {
            messageStorage.widgetMessages.remove(at: index)
            print("✅ Removed: \(message.text)")
        } else if messageStorage.widgetMessages.count < 4 {
            messageStorage.widgetMessages.append(message)
            print("✅ Added: \(message.text)")
        }

        if let data = try? JSONEncoder().encode(messageStorage.widgetMessages) {
            sharedDefaults?.set(data, forKey: "widgetMessages")
            WidgetCenter.shared.reloadAllTimelines()
        }
    }

}

#Preview {
    NavigationStack {
        WidgetSettingsView()
            .environmentObject(MessageStorage())
    }
}
