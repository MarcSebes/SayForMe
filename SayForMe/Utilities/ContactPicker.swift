//
//  ContactPicker.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/27/25.
//

import SwiftUI
import ContactsUI

struct ContactPicker: UIViewControllerRepresentable {
    var onSelect: (String, String) -> Void

    func makeUIViewController(context: Context) -> CNContactPickerViewController {
        let picker = CNContactPickerViewController()
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: CNContactPickerViewController, context: Context) {}

    func makeCoordinator() -> Coordinator {
        Coordinator(onSelect: onSelect)
    }

    class Coordinator: NSObject, CNContactPickerDelegate {
        let onSelect: (String, String) -> Void

        init(onSelect: @escaping (String, String) -> Void) {
            self.onSelect = onSelect
        }

        func contactPicker(_ picker: CNContactPickerViewController, didSelect contact: CNContact) {
            let name = CNContactFormatter.string(from: contact, style: .fullName) ?? "Unknown"
            let number = contact.phoneNumbers.first?.value.stringValue ?? ""
            onSelect(name, number)
        }
    }
}

