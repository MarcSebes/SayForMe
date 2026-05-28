//
//  ThemeSelectionView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/25/25.
//

import SwiftUI

struct ThemeSelectionView: View {
    @EnvironmentObject var themeManager: ThemeManager
    var onboardingMode: Bool = false

    var body: some View {
        List {
            ForEach(themeManager.themes, id: \.name) { theme in
                Button(action: {
                    themeManager.selectTheme(theme)
                }) {
                    HStack {
                        VStack(alignment: .leading) {
                            Text(theme.name)
                                .font(.headline)

                            HStack(spacing: 4) {
                                ForEach(theme.colors.prefix(5), id: \.name) { color in
                                    color.color
                                        .frame(width: 24, height: 24)
                                        .cornerRadius(6)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 6)
                                                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
                                        )
                                }
                            }
                        }

                        Spacer()

                        if theme.name == themeManager.selectedThemeName {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.accentColor)
                        }
                    }
                    .padding(.vertical, 6)
                }
            }
        }
        .navigationTitle("Choose Theme")
    }
}

#Preview {

        ThemeSelectionView()
            .environmentObject(ThemeManager())

}

