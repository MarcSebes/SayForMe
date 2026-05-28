//
//  AppearanceHelper.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/25/25.
//

import Foundation
import SwiftUI

struct AppearanceHelper {
    static func configureTabBarAppearance() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
/*
        let isDark = UITraitCollection.current.userInterfaceStyle == .dark

        appearance.backgroundColor = isDark
            ? UIColor(named: "TabBarDarkColor") ?? UIColor.systemGray6
            : UIColor(named: "TabBarLightColor") ?? UIColor.white
*/
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
}
