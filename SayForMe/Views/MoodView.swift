//
//  MoodView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/25/25.
//

// MARK: - MoodView.swift

import SwiftUI

struct MoodView: View {
    @EnvironmentObject var moodManager: MoodManager
    var onMoodSelected: (() -> Void)? = nil

    @State private var selectedMood: Mood? = nil
    @State private var moodPulseStates: [UUID: Bool] = [:]
    @State private var showToast = false

    var body: some View {
        ZStack {
            VStack(alignment: .center) {
              //  Text("How are you feeling?")
                //    .font(.subheadline)

                ScrollView(.vertical, showsIndicators: false) {
                    HStack(spacing: 15) {
                        ForEach(moodManager.moods) { mood in
                           
                            MoodCircleButton(
                                icon: mood.icon,
                                title: mood.name,
                                backgroundColor: mood.color,
                                foregroundColor: .primary,
                                ringColor: mood.iconColor,
                                isPulsing: Binding(
                                    get: { moodPulseStates[mood.id] ?? false },
                                    set: { moodPulseStates[mood.id] = $0 }
                                )
                            ) {
                                moodManager.selectMood(mood)
                                selectedMood = mood
                                moodPulseStates[mood.id] = true

                                withAnimation(.easeInOut(duration: 0.3)) {
                                    showToast = true
                                }

                                DispatchQueue.main.asyncAfter(deadline: .now() + 0.25) {
                                    moodPulseStates[mood.id] = false
                                }

                                DispatchQueue.main.asyncAfter(deadline: .now() + 1.2) {
                                    withAnimation {
                                        showToast = false
                                        onMoodSelected?()
                                    }
                                }
                            }
                            .frame(minWidth: 60)
                        }
                    }
                    .padding(.horizontal)
                }
                .frame(height: 100)
            }
            .padding(.top, 20)
            .frame(maxHeight: 160) // ✅ THIS locks the popup height

            if showToast {
                VStack {
                    Spacer()
                    ToastView(message: "Mood logged!", icon: "checkmark.seal")
                        .padding(.bottom, 12)
                }
                .transition(.opacity)
                .zIndex(1)
            }
        }
    }


}



#Preview {
    MoodView().environmentObject(MoodManager())
}




