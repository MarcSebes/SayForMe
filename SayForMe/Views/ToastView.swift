//
//  ToastView.swift
//  SayForMe
//
//  Created by Marc Sebes on 4/4/25.
//

import SwiftUI

struct ToastView: View {
    let message: String
    let icon: String?

    var body: some View {
        HStack(spacing: 8) {
            if let icon = icon {
                Image(systemName: icon)
            }
            Text(message)
                .font(.subheadline)
                .bold()
        }
        .foregroundColor(.white)
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
        .background(Capsule().fill(Color.black.opacity(0.85)))
        .transition(.move(edge: .bottom).combined(with: .opacity))
    }
}


