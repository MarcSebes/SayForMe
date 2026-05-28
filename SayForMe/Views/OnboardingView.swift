//
//  OnboardingView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/26/25.
//

import SwiftUI

struct OnboardingView: View {
    @Binding var hasCompletedOnboarding: Bool
    @State private var step: Int = 0
    
    var body: some View {
        VStack {
            switch step {
            case 0:
                VStack(spacing: 20) {
                    Spacer()
                    Image("AppLogo")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120, height: 120)
                        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
                        .shadow(radius: 6)
                    Text("Welcome to SayForMe")
                        .font(.largeTitle)
                        .bold()
                    Text("This app helps you express your needs with quick messages. Before we can begin, we'll need to setup a who receives those messages")
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    Spacer()
                    Button("Get Started") {
                        step = 1
                    }
                    .buttonStyle(.borderedProminent)
                }
                .padding()

            case 1:
                VStack(spacing: 12) {
                /*
                 Text("Step 1 of 3")
                        .font(.caption)
                        .foregroundColor(.gray)
                 */
                    Text("Choose a Primary Contact")
                        .font(.title2)
                    Text("Tap \(Image(systemName: "person.crop.circle.badge.plus")) to select the person that will receive the messages you send from this app.")
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .padding(.bottom)
                    CustomizeContactsView(onboardingMode: true)
                    Button("Finish") {
                        hasCompletedOnboarding = true
                        print("🔁 Set hasCompletedOnboarding to true")
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.top)
                }
                .padding()
/*
            case 2:
                VStack(spacing: 12) {
                    Text("Step 2 of 3")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Text("Choose a Theme")
                        .font(.title2)
                    Text("Pick a color palette that feels good to you.")
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .padding(.bottom)
                    ThemeSelectionView(onboardingMode: true)
                    Button("Next") {
                        step = 3
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.top)
                }
                .padding()
*/
  
            /*
            case 3:
                VStack(spacing: 12) {
                    Text("Step 3 of 3")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Text("Set Up Your Homepage Widget")
                        .font(.title2)
                    Text("Choose which messages appear in your homepage widget, and how they're displayed.")
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .padding(.bottom)
                    WidgetSettingsView(onboardingMode: true)
                    Button("Finish") {
                        hasCompletedOnboarding = true
                    }
                    .buttonStyle(.borderedProminent)
                    .padding(.top)
                }
                .padding()
*/

            default:
                EmptyView()
            }
        }
    }
}

#Preview {
    OnboardingView(hasCompletedOnboarding: .constant(false))
        .environmentObject(ContactManager())
        .environmentObject(ThemeManager())
}
