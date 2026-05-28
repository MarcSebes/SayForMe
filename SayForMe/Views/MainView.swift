//
//  MainView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/22/25.
//

import SwiftUI

//MARK: - MAIN TAB VIEW
struct MainView: View {
    @EnvironmentObject var contactManager: ContactManager
    @EnvironmentObject var moodManager: MoodManager
    @EnvironmentObject var themeManager: TileThemeManager
    @EnvironmentObject var messageStorage: MessageStorage
    @State private var showPopover = false
    
    var body: some View {
        let moodForButton = Mood2(
            name: "",
            icon: "face.smiling.inverse",
            iconColor: Color(hex: "#ffffff"),
            innerRingColor: Color(hex: "#6AB46A"),
            outerRingColor: Color(hex: "#AED6AE")
            )
        ZStack(alignment:.bottom) {
            TabView {
                // Messages Tab
                NavigationStack {
                    HomeView()
                }
                .tabItem {
                    Label("Home", systemImage: "house.fill")
                }
                
                // Mood Tab
                NavigationStack {
                    HomeView()
                }
                .tabItem {
                    Label("Mood", systemImage: "cloud.sun")
                }
                
                // Settings Tab
                NavigationStack {
                    ProfileView()
                }
                .tabItem {
                    Label("Settings", systemImage: "person")
                }
            }
            // Use system material for adaptive TabBar background
            .toolbarBackground(.ultraThinMaterial, for: .tabBar)
            .toolbarBackground(.visible, for: .tabBar)
            .tint(Color("AccentColor"))
           
            
            // Action Button Overlays in middle of TabView
            Mood2Button(mood: moodForButton) {
                showPopover.toggle()
            }
            .popover(
                isPresented: self.$showPopover,
                content: {
                    ZStack{
                        Color("CircleButtonBackground")

                    MoodSection(moods: Mood2Defaults)
                        .padding()
                        .presentationCompactAdaptation(.none)
                    }
                }
            )
        }
    }
}





// MARK: - HOME CONTENT
struct HomeView: View {
    @State var showMoodView = false
    
    var body: some View {

        // Set App Background Color
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()
            
        // Begin Content
            ScrollView {
                VStack {
                    //--------------------------//
                    // ----- Messages Section ----- //
                    //--------------------------//
                    contentSection(sectionTitle: "Send a Message") {
                        MessageSection(items: messageItems)
                    }
                    
                   Spacer(minLength:60)
                    //--------------------------//
                    // ----- Mood Section ----- //
                    //--------------------------//
                    if showMoodView {
                        contentSection(sectionTitle: "Log a Mood") {
                            MoodSection(moods: Mood2Defaults)
                        }
                    }

                } // End Main VStack
            } // End Scroll View
            .navigationTitle("Welcome")

        }

    }
}

// MARK: - COMPONENTS
/// Reusable Component to display Section Title and Content
struct contentSection<Content: View>: View {
    let sectionTitle: String
    let content: Content
    
    init(sectionTitle: String, @ViewBuilder content: () -> Content) {
            self.sectionTitle = sectionTitle
            self.content = content()
        }
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text(sectionTitle)
                .font(.title2).bold()
                .padding(.horizontal)
            content
        }
        .padding(.vertical)
    }
}


// MARK: - MESSAGES
/// View that Displays Message Buttons
struct MessageSection: View {
    var items: [MessageItem]

    private let columns = Array(repeating: GridItem(.flexible(), spacing: 16), count: 3)

    var body: some View {
        LazyVGrid(columns: columns, spacing: 16) {
            ForEach(items) { item in
                CardButton(item: item) {
                    // TODO: implement action to send the message
                }
            }
        }
        .padding(.horizontal)
    }
}

/// Represents a customizable message action
struct MessageItem: Identifiable, Hashable {
    let id = UUID()
    var title: String
    var systemImageName: String
}

/// Enables rounding specific corners of a rectangle
struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners
    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}


/// A reusable button styled to match Apple Fitness-style cards
struct SquareButton: View {
    @Environment(\.colorScheme) private var colorScheme
    var item: MessageItem
    var action: () -> Void = {}
    let cornerradius: CGFloat = 14

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: item.systemImageName)
                    .font(.system(size: 24))
                    .foregroundColor(.white)
                

                Text(item.title)
                    .font(.callout)
                    .foregroundColor(.white)
            }
            .padding()
            .frame(maxWidth: .infinity, minHeight: 100, alignment: .leading)
            .background(Color(hex: "#AD343E"))
            .cornerRadius(24)
            
        }
        .buttonStyle(PlainButtonStyle())
    }
}

/// A reusable button styled to match Apple Fitness-style cards
struct CardButton: View {
    @Environment(\.colorScheme) private var colorScheme
    var item: MessageItem
    var action: () -> Void = {}
    let cornerradius: CGFloat = 14

    var body: some View {
        Button(action: action) {
            ZStack {
                // Card background always white
                RoundedRectangle(cornerRadius: cornerradius, style: .continuous)
                    .fill(Color(hex: "#ffffff"))
                    .shadow(color: Color.black.opacity(0.1), radius: 4, x: 0, y: 2)

                VStack(spacing: 0) {
                    // Top: icon image tinted black in dark, primary in light
                    Image(systemName: item.systemImageName)
                       // .resizable()
                       // .scaledToFit()
                        .font(.system(size: 40))
                        .frame(height: 80)
                        .padding(.top, 16)
                        .foregroundColor(
                            colorScheme == .dark ? .white : .primary
                        )

                    Spacer()

                    // Bottom: fixed gray text area with bottom-corner rounding
                    ZStack {
                        // Use a custom Asset color so it's consistent in both modes
                        Color(hex: "#8F87C0")
                            .clipShape(
                                RoundedCorner(radius: cornerradius, corners: [.bottomLeft, .bottomRight])
                            )
                        Text(item.title)
                            .font(.caption).bold()
                            .foregroundColor(
                                colorScheme == .dark ? .black : .primary
                            )
                            .padding(.vertical, 8)
                    }
                    .frame(height: 35)
                }
            }

        }
        .buttonStyle(.plain)
    }
}

/// Default tappable messages; users can customize this list
let messageItems: [MessageItem] = [
    MessageItem(title: "Struggling", systemImageName: "brain"),
    MessageItem(title: "RSD", systemImageName: "figure.run"),
    MessageItem(title: "Loud", systemImageName: "speaker.wave.3"),
    MessageItem(title: "Clothes", systemImageName: "tshirt"),
    MessageItem(title: "Medicine", systemImageName: "pills"),
    MessageItem(title: "Food", systemImageName: "fork.knife")
]


// MARK: - Moods

/// A mood representation with name, icon, and ring colors
struct Mood2: Identifiable {
    let id = UUID()
    let name: String
    let icon: String        // SF Symbol name
    let iconColor: Color    // Color for the symbol
    let innerRingColor: Color
    let outerRingColor: Color
}

/// Circular Button that user will tap to log a mood
struct Mood2Button: View {
    @Environment(\.colorScheme) private var colorScheme
    var mood: Mood2
    var action: () -> Void = {}
    
    var body: some View {
        Button(action: {
            action()
        }) {
            VStack(spacing: 4) {
                ZStack {
                    Circle() //OuterCircle Lighter Color
                        .frame(width: 50, height: 50)
                        .foregroundColor(mood.outerRingColor)
                    Circle() //InnerCircle Darker Color
                        .frame(width: 40, height: 40)
                        .foregroundColor(mood.innerRingColor)
                    Image(systemName: mood.icon)
                        .foregroundColor(mood.iconColor)
                        .font(.system(size: 28))
                        .frame(width: 28, height: 28)
                        .clipped()
                        .environment(\.colorScheme, .light)
                }
                if !mood.name.isEmpty {
                    Text(mood.name)
                        .font(.caption2).bold()
                }
                
            }
        } /// End Button
    }
}

/// Message Section that can be inserted into main view
struct MoodSection: View {
    var moods: [Mood2]

    var body: some View {
        
        VStack (alignment: .center) {
            HStack(spacing: 15) {
                ForEach(moods) { mood in
                    Mood2Button(mood: mood){
                        // TODO: implement action to log the mood
                    }
                    .buttonStyle(PlainButtonStyle())
                    .foregroundColor(.black)
                }
            }
            // Horizontal Padding for Row of Buttons
            //.padding(.horizontal)
        }
    }
}

/// Default set of moods that will be options for  logging
let Mood2Defaults: [Mood2] = [
    Mood2(
        name: "Happy",
        icon: "face.smiling.inverse",
        iconColor: Color(hex: "#ffffff"),
        innerRingColor: Color(hex: "#F4CF3E"),
        outerRingColor: Color(hex: "#FCF3CF")
    ),
    Mood2(
        name: "OK",
        icon: "leaf.fill",
        iconColor: Color(hex: "#ffffff"),
        innerRingColor: Color(hex: "#6AB46A"),
        outerRingColor: Color(hex: "#AED6AE")
    ),
    Mood2(
        name: "Sad",
        icon: "cloud.rain.fill",
        iconColor: Color(hex: "#ffffff"),
        innerRingColor: Color(hex: "#5DADE2"),
        outerRingColor: Color(hex: "#AED6F1")
    ),
    Mood2(
        name: "Tired",
        icon: "powersleep",
        iconColor: Color(hex: "#ffffff"),
        innerRingColor: Color(hex: "#A569BD"),
        outerRingColor: Color(hex: "#D2B4DE")
    ),
    Mood2(
        name: "Stressed",
        icon: "bolt.fill",
        iconColor: Color(hex: "#ffffff"),
        innerRingColor: Color(hex: "#E74C3C"),
        outerRingColor: Color(hex: "#F1948A")
    )
]



#Preview {
    MainView()
        .environmentObject(ContactManager())
        .environmentObject(MoodManager.preview)
        .environmentObject(TileThemeManager())
        .environmentObject(MessageStorage())
}

