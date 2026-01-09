//
//  DAtasBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/10/14.
//

import SwiftUI

struct DAtasBootcamp: View {
    @State var fruits: [String] = ["Apples", "Bananas", "Oranges", "Pineapple", "Mango", "Strawberries", "Blueberries", "Kiwis", "Avocados"]
    var body: some View {
        NavigationStack {
            List { 
                Section(content: {
                    ForEach(fruits, id: \.self) { fruit in
                        Text(fruit)
                    }
                    .onDelete { indexSet in
                        fruits.remove(atOffsets: indexSet)
                    }
                    .onMove { indexSet, to in
                        fruits.move(fromOffsets: indexSet, toOffset: to)
                    }
                }, header: {
                    Text("Fruits")
                })
            }
            .navigationTitle("Grocery Shop")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    EditButton()
                }
                
                ToolbarItem(placement: .topBarLeading) {
                    HStack {
                        Image(systemName: "flame.fill")
                        Image(systemName: "star.fill")
                    }
                }
            }
        }
    }
}

#Preview {
    DAtasBootcamp()
}
