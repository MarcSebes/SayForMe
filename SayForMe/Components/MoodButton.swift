//
//  MoodButton.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/26/25.
//

import SwiftUI

struct MoodButton: View {
    let mood: Mood
    let isSelected: Bool
    let action: () -> Void

    
    var body: some View {

        


        
        CircleButton(
                    icon: mood.icon,
                    title: mood.name,
                    backgroundColor: Color(hex: "ff9500"),
                    foregroundColor: .primary,
                    ringColor: Color(hex: "ffdcac"),
                    action: action
                )
    }
}

struct OldMoodButton: View {
    let mood: Mood
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Circle()
                    .fill(mood.color.opacity(isSelected ? 1.0 : 1.0))
                    .frame(width: 50, height: 50)

                Image(systemName: mood.icon)
                    .foregroundColor(mood.iconColor)
                    .font(.system(size: 24))
            }
            .accessibilityLabel(Text(mood.name))
        }
    }
}

/*
 CircleButton(
             icon: option.icon,
             title: option.text,
             backgroundColor: palette.background,
             foregroundColor: .primary,
             ringColor: palette.ring,
             action: onTap
         )
}
}

let palettes: [CircleButtonColorPalette] = [
CircleButtonColorPalette(background: Color(hex: "ff9500"), ring: Color(hex: "ffdcac")), // Orange
CircleButtonColorPalette(background: Color(hex: "af53dd"), ring: Color(hex: "e6c6f4")), // Purple
CircleButtonColorPalette(background: Color(hex: "31ade6"), ring: Color(hex: "bbe4f6")), // Blue
CircleButtonColorPalette(background: Color(hex: "37c75a"), ring: Color(hex: "bcecc8"))  // Green
]
 */

