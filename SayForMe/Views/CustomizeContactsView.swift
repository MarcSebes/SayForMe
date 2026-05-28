//
//  CustomizeContactsView.swift
//  SayForMe
//
//  Created by Marc Sebes on 3/27/25.
//

import SwiftUI

struct CustomizeContactsView: View {
    var onboardingMode: Bool = false
    @EnvironmentObject var contactManager: ContactManager
    @State private var isPresentingEditor = false
    @State private var editingContact: Contact? = nil
    @State private var isShowingContactPicker = false

    var body: some View {
        NavigationStack {
            List {
                ForEach(contactManager.contacts) { contact in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(contact.name)
                            Text(contact.phoneNumber)
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                        if contact == contactManager.selectedContact {
                            Image(systemName: "checkmark.circle.fill")
                                .foregroundColor(.accentColor)
                        }
                    }
                    .contentShape(Rectangle())
                    .onTapGesture {
                        contactManager.selectedContact = contact
                        contactManager.saveSelectedContact()
                    }
                    .contextMenu {
                        Button("Edit") {
                            editingContact = contact
                        }
                        Button("Delete", role: .destructive) {
                            contactManager.deleteContact(contact)
                        }
                    }
                    .swipeActions(edge: .trailing) {
                        Button(role: .destructive) {
                            contactManager.deleteContact(contact)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                        Button {
                            editingContact = contact
                        } label: {
                            Label("Edit", systemImage: "pencil")
                        }
                        .tint(.blue)
                    }
                }
            }
            .navigationTitle("Contacts")
            .toolbar {
                ToolbarItemGroup(placement: .primaryAction) {
                    Button {
                        isShowingContactPicker = true
                    } label: {
                        Label("Import Contact", systemImage: "person.crop.circle.badge.plus")
                    }
/*
 // NOTE: Forcing user to choose from the their contacts until someone complains
 
                    Button(action: {
                        isPresentingEditor = true
                    }) {
                        Label("Add Contact", systemImage: "plus")
                    }
 */
                }
            }
            .sheet(isPresented: $isPresentingEditor) {
                EditContactView()
                    .environmentObject(contactManager)
            }
            .sheet(item: $editingContact) { contact in
                EditContactView(contact: contact)
                    .environmentObject(contactManager)
            }
            .sheet(isPresented: $isShowingContactPicker) {
                ContactPicker { name, phone in
                    contactManager.addContact(name: name, phoneNumber: phone)
                }
            }
        }
    }
}

#Preview {
    CustomizeContactsView()
        .environmentObject(ContactManager())
}
