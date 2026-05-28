//
//  TileThemeSelectionView.swift
//  SayForMe
//
//  Created by Marc Sebes on 4/6/25.
//
import SwiftUI

struct TileThemeSelectionView: View {
    @EnvironmentObject var themeManager: TileThemeManager
    var onboardingMode: Bool = false

    var body: some View {

        List {
            Section(header: Text("Select a Color Theme")) {
                ForEach(themeManager.tileColorThemes, id: \.name) { theme in
                    Button(action: {
                        themeManager.selectTileTheme(theme)
                    }) {
                        HStack {
                            VStack(alignment: .leading) {
                                Text(theme.name)
                                    .font(.headline)
                                
                                HStack(spacing: 8) {
                                    ForEach(theme.colors.prefix(5), id: \.id) { palette in
                                        VStack(spacing: 4) {
                                            Image(systemName: "brain")
                                                .foregroundColor(palette.iconColor)
                                                .font(.system(size: 14))
                                            
                                            Text("Text")
                                                .font(.caption2)
                                                .foregroundColor(palette.textColor)
                                        }
                                        .padding(12)
                                        .background(palette.background)
                                        .cornerRadius(8)
                                        .overlay(
                                            RoundedRectangle(cornerRadius: 8)
                                                .stroke(Color.gray.opacity(0.2), lineWidth: 0.5)
                                        )
                                    }
                                }
                            }
                            
                            Spacer()
                            
                            if theme.name == themeManager.selectedTileThemeName {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.accentColor)
                            }
                        }
                        .padding(.vertical, 6)
                    }
                }
            }
        }
        .navigationTitle("Color Theme")
    }
}

#Preview {
    NavigationStack {
        TileThemeSelectionView()
            .environmentObject(TileThemeManager())
    }
}
