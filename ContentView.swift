//
//  ContentView.swift
//  TimeBlockerv2
//
//  Created by Griffin O'Connell on 12/20/25.
//

import SwiftUI
struct taskCat: Identifiable, Hashable {
    let name: String
    let id = UUID()
}

private var taskcat = [
    taskCat(name: "School"),
    taskCat(name: "Work"),
    taskCat(name: "Personal"),
    taskCat(name: "YouTube")
]

struct ContentView: View {
    var body: some View {
        @State var multiSelection = Set<UUID>()
        ZStack{
            Color(.black).ignoresSafeArea()
            VStack{
                Text("Major Tasks!")
                    .font(.largeTitle)
                    .background(Rectangle().foregroundColor(.red))
                    .padding()
                NavigationView{
                    List (taskcat, selection: $multiSelection){
                        Text($0.name)
                    }
                    .navigationTitle("To-Do")
                    .toolbar {EditButton()}
                }
            }
            }
        }
        
    }

#Preview {
    ContentView()
}
