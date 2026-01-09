//
//  ExtractSubviewsBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/27.
//

import SwiftUI

struct ExtractSubviewsBootcamp: View {
    var body: some View {
        ZStack {
            Color(#colorLiteral(red: 0.2588235438, green: 0.7568627596, blue: 0.9686274529, alpha: 1))
                .ignoresSafeArea()
            
            HStack {
                MyItem(title: "Bananas", count: 5, color: .yellow)
                MyItem(title: "Apples", count: 15, color: .red)
                MyItem(title: "Oranges", count: 45, color: .orange)
            }
        }
    }
}

#Preview {
    ExtractSubviewsBootcamp()
}

struct MyItem: View {
    let title: String
    let count: Int
    let color: Color
    
    var body: some View {
        VStack {
            Text("\(count)")
            
            Text(title)
        }
        .padding()
        .background(color)
        .cornerRadius(10)
        .shadow(radius: 5)
    }
}
