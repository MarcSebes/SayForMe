//
//  Models.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/22/25.
//

import Foundation
import SwiftUI
import WidgetKit


// -----------------------------//
// Message Related Models
// -----------------------------//
struct MessageOption: Identifiable, Codable, Equatable {
    var id = UUID()
    let text: String
    let category: String
    let icon: String
    let urgent: Bool? // ← fixed

    init(id: UUID = UUID(), text: String, category: String, icon: String, urgent: Bool? = false) {
        self.id = id
        self.text = text
        self.category = category
        self.icon = icon
        self.urgent = urgent
    }


    // MARK: - Dynamic color helper
    func color(index: Int, from theme: ColorTheme) -> Color {
        if theme.colors.indices.contains(index) {
            return theme.colors[index].color
        } else {
            return Color.blue // fallback
        }
    }
}



// -----------------------------//
// Color and Theme Related Models
// -----------------------------//


extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")

        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)

        let r = Double((rgb >> 16) & 0xFF) / 255
        let g = Double((rgb >> 8) & 0xFF) / 255
        let b = Double(rgb & 0xFF) / 255

        self.init(red: r, green: g, blue: b)
    }

    var toHex: String? {
        guard let cgColor = UIColor(self).cgColor.components else { return nil }
        let r = Int((cgColor[0] * 255).rounded())
        let g = Int((cgColor[1] * 255).rounded())
        let b = Int((cgColor.count > 2 ? cgColor[2] : cgColor[0]) * 255.0)
        return String(format: "#%02X%02X%02X", r, g, b)
    }
}

// MARK: - Color Extension for Hex Codes
extension Color {
    /// Initialize Color from a hex code string, e.g. "#FFAA33" or "FFAA33"
    init(hex2: String) {
        let hexString = hex2.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hexString).scanHexInt64(&int)

        let a, r, g, b: UInt64
        switch hexString.count {
        case 3: // RGB (12-bit): "RGB" -> "RRGGBB"
            (a, r, g, b) = (255,
                             (int >> 8) * 17,
                             (int >> 4 & 0xF) * 17,
                             (int & 0xF) * 17)
        case 6: // RGB (24-bit): "RRGGBB"
            (a, r, g, b) = (255,
                             int >> 16,
                             int >> 8 & 0xFF,
                             int & 0xFF)
        case 8: // ARGB (32-bit)
            (a, r, g, b) = (int >> 24,
                             int >> 16 & 0xFF,
                             int >> 8 & 0xFF,
                             int & 0xFF)
        default:
            (a, r, g, b) = (255, 0, 0, 0) // default to black on invalid input
        }

        self.init(
            .sRGB,
            red:   Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}









struct PaletteColor: Identifiable, Codable, Equatable {
    let id: UUID
    let hex: String
    let name: String?
    let temperature: Temperature
    

    enum Temperature: String, Codable {
        case warm, cool, neutral
    }

    var color: Color {
        Color(hex: hex)
    }

    init(hex: String, name: String?, temperature: Temperature) {
        self.id = UUID()
        self.hex = hex
        self.name = name
        self.temperature = temperature
    }

    init(color: Color, name: String?, temperature: Temperature) {
        self.init(hex: color.toHex ?? "#000000", name: name, temperature: temperature)
    }
}
extension Array {
    subscript(safe index: Int) -> Element? {
        indices.contains(index) ? self[index] : nil
    }
}

func color(index: Int, from theme: ColorTheme) -> Color {
    theme.colors[safe: index]?.color ?? .blue
}









struct ColorTheme {
    let name: String
    let colors: [PaletteColor]
}

let greenTheme = ColorTheme(
    name: "Green",
    colors: [
        PaletteColor(color: Color(hex: "#33c659"), name: "darker green", temperature: .cool),
        PaletteColor(color: Color(hex: "#bcecc7"), name: "lighter green", temperature: .cool)
    ]
)





let greensTheme = ColorTheme(
    name: "Greens",
    colors: [
        PaletteColor(color: Color(hex: "#B0B4AE"), name: "Misty Lilac", temperature: .cool),
        PaletteColor(color: Color(hex: "#858872"), name: "Cloud Blue", temperature: .cool)
    ]
)

let calmCmallTheme = ColorTheme(
    name: "Calm Small",
    colors: [
        PaletteColor(color: Color(hex: "#DAD7CD"), name: "Watermelon Blush", temperature: .warm),
        PaletteColor(color: Color(hex: "#A3B18A"), name: "Sand Beige", temperature: .warm),
        PaletteColor(color: Color(hex: "#6B4F3B"), name: "Cloud Blue", temperature: .cool),
        PaletteColor(color: Color(hex: "#557A46"), name: "Mint Green", temperature: .cool),

    ]
)

let calmTheme = ColorTheme(
    name: "Calm",
    colors: [
        PaletteColor(color: Color(hex: "#ADB2D4"), name: "Lavender Blue", temperature: .cool),
        PaletteColor(color: Color(hex: "#F7E4C6"), name: "Sand Beige", temperature: .warm),
        PaletteColor(color: Color(hex: "#C7D9DD"), name: "Cloud Blue", temperature: .cool),
        PaletteColor(color: Color(hex: "#D5E5D5"), name: "Mint Green", temperature: .cool),
        PaletteColor(color: Color(hex: "#F49595"), name: "Watermelon Blush", temperature: .warm),
        PaletteColor(color: Color(hex: "#DAD4EF"), name: "Misty Lilac", temperature: .cool),
        PaletteColor(color: Color(hex: "#D9E2F2"), name: "Sky Frost", temperature: .cool),
        PaletteColor(color: Color(hex: "#EFDAD7"), name: "Coral Rose", temperature: .warm),
        PaletteColor(color: Color(hex: "#FFF1E6"), name: "Creamsicle", temperature: .neutral),
        PaletteColor(color: Color(hex: "#EEF1DA"), name: "Soft Lime", temperature: .neutral),
        PaletteColor(color: Color(hex: "#D0E4D7"), name: "Green Tea", temperature: .cool)
    ]
)
let vibrantTheme = ColorTheme(
    name: "Vibrant",
    colors: [
        PaletteColor(color: Color(hex: "#F49595"), name: "Blush", temperature: .warm),
        PaletteColor(color: Color(hex: "#FFB347"), name: "Peach", temperature: .warm),
        PaletteColor(color: Color(hex: "#FFD700"), name: "Sunflower", temperature: .warm),
        PaletteColor(color: Color(hex: "#66CCCC"), name: "Aqua", temperature: .cool)
    ]
)

let allThemes: [ColorTheme] = [calmTheme, vibrantTheme]



class ThemeManager: ObservableObject {
    @Published var themes: [ColorTheme] = [calmTheme, vibrantTheme]
    @AppStorage("selectedThemeName") var selectedThemeName: String = "Calm"

    var currentTheme: ColorTheme {
        themes.first(where: { $0.name == selectedThemeName }) ?? themes.first!
    }

    func selectTheme(_ theme: ColorTheme) {
        selectedThemeName = theme.name
        saveThemeToSharedStorage(theme)
    }
    
    private func saveThemeToSharedStorage(_ theme: ColorTheme) {
        let groupID = "group.com.marcsebes.sayforme" // <- use your App Group ID
        if let data = try? JSONEncoder().encode(theme.colors) {
            UserDefaults(suiteName: groupID)?
                .set(data, forKey: "widgetThemeColors")
            WidgetCenter.shared.reloadAllTimelines()
        }
    }
    func syncCurrentThemeToWidget() {
        saveThemeToSharedStorage(currentTheme)
    }
}

struct CircleButtonColorPalette {
    let background: Color
    let ring: Color
    let id: Int?
}

//




// -----------------------------//
//  Tile Button Colors
// -----------------------------//

// Theme Manager includes all logic to store and retrieve the theme
class TileThemeManager: ObservableObject {
    @Published var tileColorThemes: [TileColorTheme] = [calmTileTheme, originalTileTheme, modifiedTileTheme]
    @AppStorage("selectedTileThemeName") var selectedTileThemeName: String = "Calm"
   
    var currentTileTheme: TileColorTheme {
        tileColorThemes.first(where: { $0.name == selectedTileThemeName }) ?? tileColorThemes.first!
    }

    func selectTileTheme(_ theme: TileColorTheme) {
        selectedTileThemeName = theme.name
        saveTileThemeToSharedStorage(theme)
    }
    
    private func saveTileThemeToSharedStorage(_ theme: TileColorTheme) {
        let groupID = "group.com.marcsebes.sayforme"
        if let data = try? JSONEncoder().encode(theme.colors) {
            UserDefaults(suiteName: groupID)?
                .set(data, forKey: "widgetThemeColors")
            WidgetCenter.shared.reloadAllTimelines()
        }
    }
    
    func syncCurrentTileThemeToWidget() {
        saveTileThemeToSharedStorage(currentTileTheme)
    }
    
}






// A Color Theme will be chosen by the user
struct TileColorTheme {
    let name: String
    let colors: [TileColorPalette]
}

// A Theme consists of Multiple Color Palettes
struct TileColorPalette: Identifiable, Codable, Equatable {
    let id: UUID
    let hexBackground: String
    let hexIcon: String
    let hexText: String
    let isUrgent: Bool
    var name: String?

    var background: Color {
        Color(hex: hexBackground)
    }

    var iconColor: Color {
        Color(hex: hexIcon)
    }

    var textColor: Color {
        Color(hex: hexText)
    }

    init(hexBackground: String, hexIcon: String, hexText: String, isUrgent: Bool, name: String? = nil) {
        self.id = UUID()
        self.hexBackground = hexBackground
        self.hexIcon = hexIcon
        self.hexText = hexText
        self.isUrgent = isUrgent
        self.name = name
    }

    init(background: Color, iconColor: Color, textColor: Color, isUrgent: Bool, name: String? = nil) {
        self.init(
            hexBackground: background.toHex ?? "#000000",
            hexIcon: iconColor.toHex ?? "#000000",
            hexText: textColor.toHex ?? "#000000",
            isUrgent: isUrgent,
            name: name
        )
    }
}


//All Available Themes for the user to Choose Are Here
let allTileThemes: [TileColorTheme] = [calmTileTheme, darkTileTheme, originalTileTheme, modifiedTileTheme]
/*
 Hex Codes for Dark Mode
 Cornflower Blue: 758BFD
 Rebecca Purple: 6E2594
 Office Green: 0E8114
 Coral: EF8354
 Cardinal: AD343E
 Naplers Yellow: F5D547
 */


//THEME - Calm - Develoiped by Marc
let calmTileTheme = TileColorTheme(
    name: "Calm",
    colors: [
        TileColorPalette(background: Color(hex: "#0E8114"), iconColor: Color("mytabbarbgcolor"),textColor: Color("mytabbarbgcolor"), isUrgent: false, name: "Office Green"),
        TileColorPalette(background: Color(hex: "#6E2594"), iconColor: Color("mytabbarbgcolor"),textColor: Color("mytabbarbgcolor"), isUrgent: false, name: "Rebecca Purple"),
        TileColorPalette(background: Color(hex: "#758BFD"), iconColor: Color("mytabbarbgcolor"),textColor: Color("mytabbarbgcolor"), isUrgent: false, name: "Cornflower Blue"),
        TileColorPalette(background: Color(hex: "#EF8354"), iconColor: Color("mytabbarbgcolor"),textColor: Color("mytabbarbgcolor"), isUrgent: false, name: "Coral"),
        TileColorPalette(background: Color(hex: "#AD343E"), iconColor: Color("mytabbarbgcolor"),textColor: Color("mytabbarbgcolor"), isUrgent: true, name: "Cardinal"),
        TileColorPalette(background: Color(hex: "#F5D547"), iconColor: .primary,textColor: .primary, isUrgent: false, name: "Naples Yellow"),
    ]
)

//THEME - Calm - Develoiped by Marc
let oldcalmTileTheme = TileColorTheme(
    name: "Old Calm",
    colors: [
        TileColorPalette(background: Color(hex: "#FCD9DB"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: true, name:"Misty Rose"),
        TileColorPalette(background: Color(hex: "#ECE4F1"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name:"Magnolia"),
        TileColorPalette(background: Color(hex: "#E4ECF1"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name:"Alice Blue"),
        TileColorPalette(background: Color(hex: "D3E4DC"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name: "HoneyDew"),
        TileColorPalette(background: Color(hex: "#FDEDF3"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name:"Lavender Blush"),
        TileColorPalette(background: Color(hex: "#FFF1E6"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name: "Linen"),
    ]
)

//THEME - Calm - Develoiped by Marc
let darkTileTheme = TileColorTheme(
    name: "Dark",
    colors: [
        TileColorPalette(background: Color(hex: "#0D1B2A"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: true, name:"Misty Rose"),
        TileColorPalette(background: Color(hex: "#1B263B"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name:"Magnolia"),
        TileColorPalette(background: Color(hex: "#415A77"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name:"Alice Blue"),
        TileColorPalette(background: Color(hex: "#778DA9"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name: "HoneyDew"),
        TileColorPalette(background: Color(hex: "#E0E1DD"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name:"Lavender Blush"),
        TileColorPalette(background: Color(hex: "#FFF1E6"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name: "Linen"),
    ]
)



//THEME Original - inspired by Screenshot (of Quabbles?)
let originalTileTheme = TileColorTheme(
    name: "Original",
    colors: [
        TileColorPalette(background: Color(hex: "#fbe2db"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: true), // Pink
        TileColorPalette(background: Color(hex: "#e8eeee"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false),  // Pale Blue
        TileColorPalette(background: Color(hex: "#f3f2e7"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false),  // Pale Yellow
        TileColorPalette(background: Color(hex: "#d3e4dc"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false),  // Green
        TileColorPalette(background: Color(hex: "#ebe6e8"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false),  // Purple
        TileColorPalette(background: Color(hex: "#f2edce"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false)  // Yellow
    ]
)




//THEME - Original Modified - Original, but with more standardized colors
let modifiedTileTheme = TileColorTheme(
    name: "Original - Modified",
    colors: [
        TileColorPalette(background: Color(hex: "#FDE1DC"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: true, name:"Cinderella"),
        TileColorPalette(background: Color(hex: "#EFF2F3"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name:"Porcelain"),
        TileColorPalette(background: Color(hex: "#F8F6F1"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name: "Spring Wood"),
        TileColorPalette(background: Color(hex: "#CADCD4"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name: "Paris White"),
        TileColorPalette(background: Color(hex: "#E5E0E1"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name:"Bon Jour"),
        TileColorPalette(background: Color(hex: "#F3EDCF"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name:"Wheatfield")
    ]
)



// LEGACY Definition of the Tile Color Palette
let tilepalettes: [TileColorPalette] = [
    TileColorPalette(background: Color(hex: "#FCD9DB"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: true, name:"Misty Rose"), // Pink
    TileColorPalette(background: Color(hex: "#ECE4F1"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name:"Magnolia"),  // Pale Blue (old: #e8eeee)
    TileColorPalette(background: Color(hex: "#E4ECF1"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name:"Alice Blue"),// Purple (old: #ebe6e8)
    TileColorPalette(background: Color(hex: "D3E4DC"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name: "HoneyDew"),  // Green (old: #d3e4dc)
    TileColorPalette(background: Color(hex: "#FDEDF3"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name:"Lavender Blush"),  // Yellow (old: #f2edce)
    TileColorPalette(background: Color(hex: "#FFF1E6"), iconColor: Color(hex: "8b8b83"),textColor: .primary, isUrgent: false, name: "Linen"),  // Pale Yellow (old: #f3f2e7)

 
 

]


// -----------------------------//
// Contact Related Models
// -----------------------------//

struct Contact: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var phoneNumber: String
}

class ContactManager: ObservableObject {
    @Published var contacts: [Contact] = [] {
        didSet {
            saveContacts()
        }
    }

    @Published var selectedContact: Contact? {
        didSet {
            saveSelectedContact()
        }
    }

    private let contactsKey = "savedContacts"
    private let selectedContactKey = "selectedContact"

    init() {
        loadContacts()
        loadSelectedContact()
    }

    func addContact(name: String, phoneNumber: String) {
        let newContact = Contact(id: UUID(), name: name, phoneNumber: phoneNumber)
        contacts.append(newContact)
        
        // Automatically select the first contact if none selected yet
         if selectedContact == nil {
             selectedContact = newContact
         }

         saveContacts()
     }

    func updateContact(_ contact: Contact) {
        if let index = contacts.firstIndex(where: { $0.id == contact.id }) {
            contacts[index] = contact
        }
    }

    func deleteContact(_ contact: Contact) {
        contacts.removeAll { $0.id == contact.id }
        if selectedContact?.id == contact.id {
            selectedContact = nil
        }
    }

    func saveSelectedContact() {
        guard let contact = selectedContact else {
            UserDefaults.standard.removeObject(forKey: selectedContactKey)
            return
        }
        do {
            let data = try JSONEncoder().encode(contact)
            UserDefaults.standard.set(data, forKey: selectedContactKey)
        } catch {
            print("Failed to save selected contact: \(error)")
        }
    }

    private func saveContacts() {
        do {
            let data = try JSONEncoder().encode(contacts)
            UserDefaults.standard.set(data, forKey: contactsKey)
        } catch {
            print("Failed to save contacts: \(error)")
        }
    }

    private func loadContacts() {
        guard let data = UserDefaults.standard.data(forKey: contactsKey) else { return }
        do {
            contacts = try JSONDecoder().decode([Contact].self, from: data)
        } catch {
            print("Failed to load contacts: \(error)")
        }
    }

    private func loadSelectedContact() {
        guard let data = UserDefaults.standard.data(forKey: selectedContactKey) else { return }
        do {
            selectedContact = try JSONDecoder().decode(Contact.self, from: data)
        } catch {
            print("Failed to load selected contact: \(error)")
        }
    }
}


// -----------------------------//
// Mood Related Models
// -----------------------------//


struct Mood: Identifiable, Codable, Equatable {
    let id: UUID
    let name: String
    let colorHex: String
    let icon: String
    let iconColorHex: String
    let circleID: Int

    // Computed property to turn hex into Color
    var color: Color {
        Color(hex: colorHex)
    }
    
    var iconColor: Color {
        Color(hex: iconColorHex)
    }

    init(id: UUID = UUID(), name: String, icon: String, color: Color, iconColor: Color, circleID: Int)  {
        self.id = id
        self.name = name
        self.icon = icon
        self.colorHex = color.toHex ?? "#000000"
        self.iconColorHex = iconColor.toHex ?? "#000000"
        self.circleID = circleID
    }
}







struct MoodEntry: Identifiable, Codable {
    let id: UUID
    let mood: Mood
    let timestamp: Date

    // Convenience initializer for new entries
    init(mood: Mood, timestamp: Date = Date()) {
        self.id = UUID()
        self.mood = mood
        self.timestamp = timestamp
    }
}

//make mood timestamps easier to read
extension Date {
    var formattedRelative: String {
        let formatter = RelativeDateTimeFormatter()
        formatter.unitsStyle = .short // try .full or .short for other styles
        return formatter.localizedString(for: self, relativeTo: Date())
    }
}

enum StorageKeys {
    static let selectedMood = "selectedMood"
    static let moodLog = "moodLog"
    static let selectedContact = "selectedContact"
}

// New Button Style Color Array
let moodpalettes: [CircleButtonColorPalette] = [
    CircleButtonColorPalette(background: Color(hex: "ff9500"), ring: Color(hex: "ffdcac"), id: 1), // Orange
    CircleButtonColorPalette(background: Color(hex: "af53dd"), ring: Color(hex: "e6c6f4"), id: 2), // Purple
    CircleButtonColorPalette(background: Color(hex: "31ade6"), ring: Color(hex: "bbe4f6"), id: 3), // Blue
    CircleButtonColorPalette(background: Color(hex: "37c75a"), ring: Color(hex: "bcecc8"),id: 4),  // Green
    CircleButtonColorPalette(background: Color(hex: "ff9500"), ring: Color(hex: "ffdcac"), id: 5), // Orange
]
