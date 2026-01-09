//
//  Shapes.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/26.
//

import SwiftUI

struct Shapes: View {
    var body: some View {
       // Circle()
            //.fill(.blue)
            //.stroke()
//            .stroke(.green)
//            .stroke(.brown, lineWidth: 30 )
//            .stroke(
//                .cyan,
//                style: StrokeStyle(
//                    lineWidth: 20,
//                    lineCap: .butt,
//                    dash: [10],
////                    dashPhase: 5
//            .trim(from: 0, to: 0.8)
//            .stroke(lineWidth: 8)
        
        
//        Ellipse()
//            .fill(.blue)
//            .frame(width: 200, height: 100)
        
        Capsule()
        
            .frame(width: 200, height: 100)
        
        
        Rectangle()
            .frame(width: 200, height: 100)
        
        RoundedRectangle(cornerRadius: 20)
            .frame(width: 200, height:60)
    }
}

#Preview {
    Shapes()
        .padding()
}
