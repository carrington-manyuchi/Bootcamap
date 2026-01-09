//
//  StacksBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/26.
//

import SwiftUI

struct StacksBootcamp: View {
    let backgroundColor: Color
    let count: Int
    let title: String
    var body: some View {
        VStack {
            
            Text("\(count)")
                .font(.largeTitle)
                .foregroundStyle(.white)
                .underline()
            
            Text(title)
                .font(.headline)
                .foregroundStyle(.white)
        }
        .frame(width: 100, height: 100)
        .background(backgroundColor)
        .cornerRadius(12)
        
    }
}

#Preview {
    VStack {
        StacksBootcamp(backgroundColor: .red, count: 5, title: "Bananas")
    }
}
