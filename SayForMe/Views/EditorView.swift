//
//  EditorView.swift
//  SayForMe
//
//  Created by Marc Sebes on 4/21/25.
//

import SwiftUI

struct EditorView: View {
    @State private var showModal = false
    
    var body: some View {
        VStack {
            Button("Show modal") {
                self.showModal = true
            }
        }
        .sheet(isPresented: $showModal) {
            print(showModal)
        } content: {
            ModalView(message: "This is Modal view")
        }
    }
}

struct ModalView: View {
    @Environment(\.dismiss) private var dismiss
    let message: String
    
    var body: some View {
        VStack {
            Text(message)
            Button("Dismiss") {
                dismiss()
            }
        }
    }
}
#Preview {
    @Previewable @State var showModal = false
    EditorView()
}
