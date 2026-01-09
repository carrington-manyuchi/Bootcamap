//
//  DataBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/10/14.
//

import SwiftUI

struct DataBootcamp: View {
    
    @State var fruits = ["Apples", "Bananas", "Oranges", "Pineapple"]
    var body: some View {
        NavigationStack {
            List {
                Section {
                    ForEach(fruits, id: \.self) { fruit in
                        Text(fruit)
                    }
                } header: {
                    HStack {
                        Text(fruits.count == 0 ? "No fruits yet" : "Fruits")
                        Image(systemName: "flame.fill")
                    }
                    .foregroundStyle(.purple)
                    .font(.headline)
                }

            }
            .navigationTitle("Grocery List")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    HStack {
                        Image(systemName: "person.circle.fill")
                    }
                }
            }
        }
    }
}

#Preview {
    DataBootcamp()
}
