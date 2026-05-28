//
//  MasterView.swift
//  SayForMe
//
//  Created by Marc Sebes on 4/21/25.
//

import SwiftUI

struct MasterView: View {

    @State private var selection = 0

    var body: some View {
//        ZStack(alignment: .bottom) {
//            TabView(selection: $selection) {
//                MoodView()
//                    .tabItem {
//                        Label("Tab 1", systemImage: "list.dash")
//                    }
//                    .tag(0)
//
//                ContentView()
//                    .tabItem {
//                        Label("Tab 2", systemImage: "list.dash")
//                    }
//                    .tag(1)
//                
//                Spacer()
//                    .tabItem {
//                        EmptyView()
//                    }
//                    .tag(2)
//                
//                ContentView()
//                    .tabItem {
//                        Label("Tab 3", systemImage: "square.and.pencil")
//                    }
//                    .tag(3)
//                
//                ContentView()
//                    .tabItem {
//                        Label("Tab 4", systemImage: "square.and.pencil")
//                    }
//                    .tag(4)
//                
//            }
//            Button {
//                
//            } label: {
//                Image(systemName: "plus")
//                    .tint(Color.white)
//            }
//            .frame(width: 50, height: 50)
//            .background(Color.green)
//            .clipShape(Circle())
//            
//        }
//        .ignoresSafeArea(.keyboard) // usefull so the button doesn't move around on keyboard show
//        .onChange(of: selection) { [selection] newValue in
//           if newValue == 2 { // replace 2 with your index
//               self.selection = selection // reset the selection in case we somehow press the middle tab
//           }
//        }
    }
}

#Preview {
    MasterView()
}
