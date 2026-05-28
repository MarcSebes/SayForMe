//
//  Buttons.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/22/25.
//

import SwiftUI

// MARK - Simple Circle Button
struct SimpleCircleButton: View {
    let icon: String
    let backgroundColor: String
    let ringColor: String
    let iconColor: String
    let action: () -> Void
    
    var body: some View {
        Button(action: {
            action()
            let generator = UIImpactFeedbackGenerator(style: .light)
            generator.impactOccurred()
        }) {
            ZStack {
                Circle() //outer ring
                    .frame(width: 50, height: 50)
                    .foregroundColor(Color(hex: backgroundColor))
                Circle() //middle ring
                    .frame(width: 45, height: 45)
                    .foregroundColor(Color(hex: ringColor))
                Circle() // inner ring
                    .frame(width: 35, height: 35)
                    .foregroundColor(Color(hex: backgroundColor))
                Image(systemName: icon)
                    .foregroundColor(Color(hex: iconColor))
                    .font(.system(size: 22))
            }
            .padding()
            
        }
    }
}
struct SimpleCircleButtons: View {
    var body: some View {
        VStack{
            SimpleCircleButton(icon:"face.smiling.fill", backgroundColor:"#31ade6", ringColor:"#bbe4f6", iconColor: "#ffffff"){
            }
            .frame(maxWidth: 300)
            .padding(5)
            }


        }
    }

/*
 SimpleCircleButton(icon:"face.smiling.fill", backgroundColor:"#31ade6", ringColor:"#bbe4f6", iconColor: "#ffffff")
     handleMoodTap()
 */


// // MARK - Circle Button
struct MoodCircleButton: View {
    let icon: String
    let title: String
    let backgroundColor: Color
    let foregroundColor: Color
    let ringColor: Color
    @Binding var isPulsing: Bool
    let action: () -> Void

    var body: some View {
        Button(action: {
            action()
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()
        }) {
            VStack(spacing: 4) {
                ZStack {
                    Circle()
                        .frame(width: 50, height: 50)
                        .foregroundColor(backgroundColor)
                    Circle()
                        .frame(width: 45, height: 45)
                        .foregroundColor(ringColor)
                    Circle()
                        .frame(width: 35, height: 35)
                        .foregroundColor(backgroundColor)
                    Image(systemName: icon)
                        .foregroundColor(.white)
                        .font(.system(size: 22))
                        .scaleEffect(isPulsing ? 1.3 : 1.0)
                        .animation(.easeInOut(duration: 0.2), value: isPulsing)
                        .frame(width: 28, height: 28)
                        .clipped()
                }
               .frame(width: 50, height: 50) // ✅ this is the key to prevent layout bounce

                Text(title)
                    .font(.subheadline)
                    .frame(height: 20) // ✅ lock title height
            }
           .frame(width: 60) // ✅ uniform width per button

        }
        .accessibilityLabel(Text(title))
    }
}










// MARK - Tile Button

struct TileButton: View {
    let icon: String
    let title: String
    let backgroundColor: Color
    let iconColor: Color
    let textColor: Color
    let action: () -> Void

    var body: some View {
        Button(action: {
            action()
            let generator = UIImpactFeedbackGenerator(style: .light)
            generator.impactOccurred()
        }) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(iconColor)
                

                Text(title)
                    .font(.headline)
                    .foregroundColor(textColor)
            }
            .padding()
            .frame(maxWidth: .infinity, minHeight: 100, alignment: .leading)
            .background(backgroundColor)
            .cornerRadius(24)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
struct TileButtons: View {
    var body: some View {
        HStack{
            TileButton(icon:"brain", title:"Struggling", backgroundColor: Color(hex:"ff9500"), iconColor: .white, textColor: .gray) {
            }

        }
        .padding()
        .frame(maxWidth: 150, minHeight: 100)
        .cornerRadius(24)
    }
}





// MARK - Circle Button
struct CircleButton: View {
    let icon: String
    let title: String
    let backgroundColor: Color
    let foregroundColor: Color
    let ringColor: Color
    let action: () -> Void

    var body: some View {
        Button(action: {
            action()
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()
        }) {
            VStack {
                ZStack {
                    Circle() //outer ring
                        .frame(width: 50, height: 50)
                        .foregroundColor(backgroundColor)
                    Circle() //middle ring
                        .frame(width: 40, height: 40)
                        .foregroundColor(ringColor)
                    Circle() // inner ring
                        .frame(width: 30, height: 30)
                        .foregroundColor(backgroundColor)
                    Image(systemName: icon)
                        .foregroundColor(.white)
                        .font(.system(size: 16))
                }
                Text(title)
                    .font(.subheadline)
            }
        }
        .accessibilityLabel(Text(title))
        }
}



struct CircleButtons: View {
    var body: some View {
        HStack{
            CircleButton(icon:"brain", title:"Struggling", backgroundColor: Color(hex:"ff9500"), foregroundColor: .white, ringColor: Color(hex:"ffdcac")) {
            }
            .frame(maxWidth: 300)
            .padding(5)
        }
    }
}

// Legacy Mindful Button //
struct MindfulButton: View {
    let icon: String
    let title: String
    let backgroundColor: Color
    let foregroundColor: Color
    let action: () -> Void

    var body: some View {
        Button(action: {
            action()
            let generator = UIImpactFeedbackGenerator(style: .medium)
            generator.impactOccurred()
        }) {
            VStack(spacing: 20) {
                Image(systemName: icon)
                    .font(.system(size: 24))
                    .foregroundColor(foregroundColor)

                Text(title)
                    .font(.headline)
                    .foregroundColor(foregroundColor)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(backgroundColor)
                    .opacity(0.8)
            )
        }
    }
}



struct Buttons: View {
    var body: some View {
        MindfulButton(icon:"brain", title:"Struggling", backgroundColor: .blue, foregroundColor: .white) {
            
        }
        .frame(width: 300, height: 150)
    }

    
    


}



#Preview {
    VStack{
        TileButton(icon:"brain", title:"Struggling", backgroundColor: Color(hex:"ff9500"), iconColor: .white, textColor: .gray) {
        }
    }
}

