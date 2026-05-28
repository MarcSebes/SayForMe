//
//  EditContactView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/27/25.
//

import SwiftUI

struct EditContactView: View {
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var contactManager: ContactManager

    var contact: Contact? = nil

    @State private var name: String = ""
    @State private var phoneNumber: String = ""

    var isEditing: Bool {
        contact != nil
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Contact Info") {
                    TextField("Name", text: $name)
                    TextField("Phone Number", text: $phoneNumber)
                        .keyboardType(.phonePad)
                }
            }
            .navigationTitle(isEditing ? "Edit Contact" : "Add Contact")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let trimmedName = name.trimmingCharacters(in: .whitespaces)
                        let trimmedNumber = phoneNumber.trimmingCharacters(in: .whitespaces)
                        if isEditing, let id = contact?.id {
                            contactManager.updateContact(Contact(id: id, name: trimmedName, phoneNumber: trimmedNumber))
                        } else {
                            contactManager.addContact(name: trimmedName, phoneNumber: trimmedNumber)
                        }
                        dismiss()
                    }
                    .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty || phoneNumber.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
            .onAppear {
                if let contact = contact {
                    name = contact.name
                    phoneNumber = contact.phoneNumber
                }
            }
        }
    }
}

#Preview {
    EditContactView(contact: Contact(id: UUID(), name: "Jane Doe", phoneNumber: "555-6789"))
        .environmentObject(ContactManager())
}

