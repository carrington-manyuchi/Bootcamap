//
//  FruitViewModel.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/10/16.
//

import SwiftUI

struct FruitModel: Identifiable {
    let id: String = UUID().uuidString
    let name: String
    let count: Int
}


class FruitViewModel: ObservableObject {
    @Published var fruitArray: [FruitModel] = []
    @Published var isLoading: Bool = false

    init() {
        getFruits()
    }

    
    func getFruits() {
        let fruit1 = FruitModel(name: "Watermelon", count: 100)
        let fruit2 = FruitModel(name: "Banana", count: 200)
        let fruit3 = FruitModel(name: "Orange", count: 300)
        let fruit4 = FruitModel(name: "Pineapple", count: 400)
        
        isLoading = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.0) {
            self.fruitArray.append(contentsOf: [fruit1, fruit2, fruit3, fruit4])
            self.isLoading = false
        }
    }
    
    func deleteFruit(at offsets: IndexSet) {
        fruitArray.remove(atOffsets: offsets)
    }
    
    func moveFruit(from: IndexSet, to: Int) {
        fruitArray.move(fromOffsets: from, toOffset: to)
    }
}

struct ViewModelBootcamp: View {
    @StateObject var fruitViewModel: FruitViewModel = FruitViewModel()
    var body: some View {
        NavigationStack {
            List {
                if fruitViewModel.isLoading {
                    ProgressView()
                        .padding(50)
                        .scaleEffect(1.5)
                        .frame(maxWidth: .infinity, alignment: .center)
                } else {
                    ForEach(fruitViewModel.fruitArray) { fruit in
                        HStack {
                            Text("\(fruit.count)")
                                .foregroundStyle(.red)
                            
                            Text(fruit.name)
                                .font(.headline)
                                .fontWeight(.semibold)
                        }
                    }
                    .onDelete(perform: fruitViewModel.deleteFruit)
                    .onMove(perform: fruitViewModel.moveFruit)
                }
            }
            .listStyle(.grouped)
            .navigationTitle("Fruit List")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    
                    NavigationLink {
                        SecondcreenView(fruitViewModel: fruitViewModel)
                    } label: {
                        Image(systemName: "arrow.right")
                            .font(.title)
                    }

                   
                }
            }
        }
    }
}

struct SecondcreenView: View {
    @ObservedObject var fruitViewModel: FruitViewModel
    @Environment(\.dismiss) var dismiss
    var body: some View {
        ZStack {
            Color.green
                .ignoresSafeArea()
            
            VStack {
                ForEach(fruitViewModel.fruitArray) { fruit in
                    Text(fruit.name)
                }
            }
        }
    }
}

#Preview {
    ViewModelBootcamp()
}
