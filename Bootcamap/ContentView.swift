//
//  ContentView.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
                .underline(true, color: .red)
                .font(.system(size: 15, weight: .heavy, design: .rounded))
               // .kerning(10)
                .multilineTextAlignment(.trailing)
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
