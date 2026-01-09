//
//  NavigationView.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/10/13.
//

import SwiftUI

struct NavigationViewBootCamp: View {
    
    @State var fruits: [String] = ["Apple", "Banana", "Orange", "Mango", "Pineapple"]
    
    @State var veggies: [String] = ["Carrot", "Broccoli", "Spinach", "Kale"]
    
    var body: some View {
        
        NavigationStack {
            List {
                Section {
                    ForEach(fruits, id: \.self) { fruit in
                        Text(fruit.capitalized)
                    }
                    .onDelete(perform: deleteFruit)
                    .onMove(perform: moveFruit)
                    .listRowBackground(Color.yellow)
                } header: {
                    HStack {
                        Text("Fruits")
                        Image(systemName: "flame.fill")
                    }
                    .foregroundStyle(.purple)
                    .font(.headline)
                }
                
                Section {
                    ForEach(veggies, id: \.self) { veggie in
                        Text(veggie.capitalized)
                    }
                    .listRowBackground(Color.green)
                } header: {
                    Text("Vegetables")
                        .foregroundStyle(.purple)
                        .font(.headline)
                }
            }
            .navigationTitle(Text("Grocery List"))
            .navigationBarItems(
                leading: EditButton(),
                trailing: addButton
            )
        }
        .tint(.red)
        
    }
    
    var addButton: some View {
        Button("Add", action: {
            addFruit("Cocunut")
        })
    }
    
    func deleteFruit(indexSet: IndexSet) {
        fruits.remove(atOffsets: indexSet)
    }
    
    func moveFruit(from: IndexSet, to: Int) {
        fruits.move(fromOffsets: from, toOffset: to)
    }
    
    func addFruit(_ fruit: String) {
        fruits.append(fruit)
    }
}

#Preview {
    NavigationViewBootCamp()
}
