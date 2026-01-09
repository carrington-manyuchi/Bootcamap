//
//  ConditionalBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/27.
//

import SwiftUI

struct ConditionalBootcamp: View {
    @State var showCircle: Bool = false
    @State var showrectangle: Bool = false
    
    var body: some View {
        VStack(spacing: 20) {
            Button("Circle Button: \(showCircle.description)") {
                showCircle.toggle()
            }
            
            if !showCircle{
                Circle()
                    .frame(width: 100, height: 100)
            }
        }
    }
}

#Preview {
    ConditionalBootcamp()
}
