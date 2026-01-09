//
//  BGOVerlayBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/26.
//

import SwiftUI

struct BGOVerlayBootcamp: View {
    var body: some View {
//        Image(systemName: "heart.fill")
//            .font(.system(size: 40))
//            .foregroundColor(.white)
//            .background(
//                Circle()
//                    .fill(
//                        LinearGradient(
//                            gradient: Gradient(colors: [Color(#colorLiteral(red: 0.5568627715, green: 0.3529411852, blue: 0.9686274529, alpha: 1)) ,Color(#colorLiteral(red: 0.2196078449, green: 0.007843137719, blue: 0.8549019694, alpha: 1))]),
//                            startPoint: .topLeading,
//                            endPoint: .bottomTrailing
//                        )
//                    )
//                    .frame(width: 100, height: 100)
//                    .shadow(
//                        color: Color(#colorLiteral(red: 0.2196078449, green: 0.007843137719, blue: 0.8549019694, alpha: 0.3044546772)),
//                        radius: 10,
//                        x: 0.0,
//                        y: 10
//                    )
//                    .overlay(alignment: .bottomTrailing, content: {
//                        Circle()
//                            .fill(.blue)
//                            .frame(width: 35, height: 35)
//                            .overlay {
//                                Text("5")
//                                    .font(.headline)
//                                    .foregroundStyle(.white)
//                            }
//                            .shadow(
//                                color: Color(#colorLiteral(red: 0.2196078449, green: 0.007843137719, blue: 0.8549019694, alpha: 0.3044546772)),
//                                radius: 10,
//                                x: 0.0,
//                                y: 10
//                            )                    })
//            )
        Image(systemName: "person")
            .font(.largeTitle)
            .foregroundStyle(.red)
        
        Image(systemName: "heart.fill")
            .font(.system(size: 40))
            .foregroundColor(.white)
            .background(
                Circle()
                    .fill(
                        LinearGradient(
                            gradient: Gradient(colors: [Color(#colorLiteral(red: 0.9098039269, green: 0.4784313738, blue: 0.6431372762, alpha: 1)), Color(#colorLiteral(red: 0.4392156899, green: 0.01176470611, blue: 0.1921568662, alpha: 1))]),
                            startPoint: .topLeading,
                            endPoint: .bottomTrailing
                        )
                    )
                    .frame(width: 100, height: 100)
                    .shadow(color: Color(#colorLiteral(red: 0.1438658578, green: 0.1841620968, blue: 0.4339985428, alpha: 0.6809550911)), radius: 10, x: 0.0, y: 0.0)
                    .overlay(alignment: .bottomTrailing, content: {
                        Circle()
                            .fill(.green)
                            .frame(width: 35, height: 35)
                            .shadow(color: Color(#colorLiteral(red: 0.1438658578, green: 0.1841620968, blue: 0.4339985428, alpha: 0.6809550911)), radius: 10, x: 0.0, y: 0.0)
                            .overlay {
                                Text("5")
                                    .font(.headline)
                                    .foregroundStyle(.white)
                            }

                    })
            )
        
        
        
    }
}

#Preview {
    BGOVerlayBootcamp()
}
