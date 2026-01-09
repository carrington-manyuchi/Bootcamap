//
//  StateBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/27.
//

import SwiftUI

struct StateBootcamp: View {
    @State var backgroundColor: Color = Color.green
    @State var myTitle: String = "My Title"
    @State var count: Int = 0
    
    var body: some View {
        ZStack {
            backgroundColor
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Text(myTitle)
                    .font(.title)
                
                Text("Count: \(count)")
                    .font(.headline)
                    .underline()
                
                HStack(spacing: 20) {
                    Button("Button 1") {
                        backgroundColor = .red
                        myTitle = "Buttom one was Pressed"
                        count += 1
                    }
                    
                    Button("button 2") {
                        backgroundColor = .purple
                        myTitle = "Buttom two was Pressed"
                            count -= 1
                    }
                }
            }
            .foregroundStyle(.white)
        }
    }
}

#Preview {
    StateBootcamp()
}
