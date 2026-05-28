//
//  QuickMessageWidget.swift
//  SayForMeWidgetExtension
//
//  Created by Marc Sebes on 3/28/25.
//

import WidgetKit
import SwiftUI

struct QuickMessageEntry: TimelineEntry {
    let date: Date
    let messages: [MessageOption]
    let theme: ColorTheme
    let layoutStyle: String // "grid" or "circular"

}

struct QuickMessageProvider: TimelineProvider {
    @Environment(\.colorScheme) var colorScheme: ColorScheme
    
    func placeholder(in context: Context) -> QuickMessageEntry {
        QuickMessageEntry(
            date: Date(),
            messages: [],
            theme: ColorTheme(
                name: "Placeholder",
                colors: [PaletteColor(hex: "#C7D9DD", name: "Placeholder", temperature: .neutral)]
            ),
            layoutStyle: "circular"
        )
    }

    func getSnapshot(in context: Context, completion: @escaping (QuickMessageEntry) -> Void) {
        let entry = QuickMessageEntry(
            date: Date(),
            messages: [],
            theme: ColorTheme(
                name: "Snapshot",
                colors: [PaletteColor(hex: "#C7D9DD", name: "Snapshot", temperature: .neutral)]
            ),
            layoutStyle: "circular"
        )
        completion(entry)
    }


    func getTimeline(in context: Context, completion: @escaping (Timeline<QuickMessageEntry>) -> Void) {
        let sharedDefaults = UserDefaults(suiteName: "group.com.marcsebes.sayforme")

        // Load Widget Style
        let layoutStyle = sharedDefaults?.string(forKey: "widgetLayoutStyle") ?? "grid"
        
        
        // Load messages
        let messages: [MessageOption]
        if let data = sharedDefaults?.data(forKey: "widgetMessages"),
           let decoded = try? JSONDecoder().decode([MessageOption].self, from: data) {
            messages = decoded
        } else {
            messages = [
                MessageOption(text: "Say something", category: "", icon: "ellipsis")
            ]
        }

        // Load theme palette
        let themeColors: [PaletteColor]
        if let data = sharedDefaults?.data(forKey: "widgetThemeColors"),
           let decoded = try? JSONDecoder().decode([PaletteColor].self, from: data) {
            themeColors = decoded
        } else {
            themeColors = [PaletteColor(hex: "#ADB2D4", name: "Default", temperature: .neutral)]
        }

        let theme = ColorTheme(name: "WidgetTheme", colors: themeColors)

        let entry = QuickMessageEntry(date: Date(), messages: messages, theme: theme, layoutStyle: layoutStyle)
        let timeline = Timeline(entries: [entry], policy: .never)
        completion(timeline)
    }

}

struct QuickMessageWidgetEntryView: View {
    var entry: QuickMessageEntry
    

    var body: some View {
        // MARK - Assign the user selected layout style
        Group {
               if entry.layoutStyle == "circular" {
                   CircularLayoutView(entry: entry)
               } else {
                   GridLayoutView(entry: entry)
               }
           }
           .padding()
           .containerBackground(for: .widget) {
               Color("WidgetBackground")
           }
       }
}





struct QuickMessageWidget: Widget {
    let kind: String = "QuickMessageWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: QuickMessageProvider()) { entry in
            QuickMessageWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Send Messages with a Tap")
        .description("Send a message from your home screen by tapping a button.")
        .supportedFamilies([.systemMedium])
    }
}


// MARK: - Optional Layouts
struct CircularLayoutView: View {
    let entry: QuickMessageEntry

    var body: some View {
        let messages = entry.messages.prefix(4)
        let theme = entry.theme

        VStack(alignment: .leading) {
           

            HStack(spacing: 16) {
                ForEach(Array(messages.enumerated()), id: \.element.id) { index, message in
                    Link(destination: makeURL(for: message)) {
                        VStack(spacing: 6) {
                            ZStack(alignment: .bottomTrailing) {
                                Circle()
                                    .strokeBorder(theme.colors[safe: index]?.color ?? .gray, lineWidth: 2)
                                    .frame(width: 60, height: 60)
                                    .overlay(
                                        Image(systemName: message.icon)
                                            .font(.title2)
                                            .foregroundColor(.primary)
                                    )
                            }
                            Text(message.text)
                                .font(.caption2)
                                .foregroundColor(.primary)
                                .lineLimit(1)
                        }
                    }
                }
            }
        }
        
    }
}







// If Grid Layout is used, apply this view
struct GridLayoutView: View {
    let entry: QuickMessageEntry

    var body: some View {
        let messages = entry.messages.prefix(4)
        let theme = entry.theme

        VStack(alignment: .center) {
            /*
             Text("How Can I Help?")
                .font(.caption)
                .foregroundColor(.secondary)
             */
            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 8) {
                ForEach(Array(messages.enumerated()), id: \.element.id) { index, message in
                    Link(destination: makeURL(for: message)) {
                        VStack {
                            Image(systemName: message.icon)
                            Text(message.text)
                                .lineLimit(1)
                                .font(.caption2)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(15)
                        .background(message.color(index: index, from: theme))
                        .cornerRadius(20)
                    }
                }
            }
        }
    }
}

// MARK: - Link Generator

func makeURL(for message: MessageOption) -> URL {
    let encodedText = message.text.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
    let encodedCategory = message.category.addingPercentEncoding(withAllowedCharacters: .urlQueryAllowed) ?? ""
    return URL(string: "sayforme://send?text=\(encodedText)&category=\(encodedCategory)")!
}

#Preview(as: .systemMedium) {
    QuickMessageWidget()
} timeline: {
    QuickMessageEntry(
        date: Date(),
        messages: [
            MessageOption(text: "Struggling", category: "HELP", icon: "brain"),
            MessageOption(text: "Food Help", category: "HELP", icon: "cart"),
            MessageOption(text: "Bored", category: "HELP", icon: "questionmark.circle"),
            MessageOption(text: "I'm Happy", category: "GOOD NEWS", icon: "dog")
        ],
        theme: calmTheme, layoutStyle: "circular"
    )
}
