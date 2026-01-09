//
//  AnimationTimingBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/30.
//

import SwiftUI

struct AnimationTimingBootcamp: View {
    @State private var isAnimating: Bool = false
    
    var body: some View {
        VStack {
            Button("Button" ) {
                withAnimation(.default) {
                    isAnimating.toggle()
                }
            }
            
            
            RoundedRectangle(cornerRadius: 20)
                .frame(width: isAnimating ? 300 :  50, height: 100)
        }
    }
}

#Preview {
    AnimationTimingBootcamp()
}
