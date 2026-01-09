//
//  ExtractBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/27.
//

import SwiftUI

struct ExtractBootcamp: View {
    
    @State var backgroundColor: Color = .pink
    var body: some View {
        ZStack {
            backgroundColor
                .ignoresSafeArea()
            
            //MARK: - contentLayer
            contentLayer
            
        }
    }
    
    var contentLayer: some View {
        VStack {
            Text("Extract Bootcamp")
                .font(.largeTitle)
            
            Button {
                buttonPressed()
            } label: {
                Text("Press Me!!")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding()
                    .background(.black)
                    .cornerRadius(10)
            }
        }
    }
    
    func buttonPressed() {
        backgroundColor = .yellow
    }
}

#Preview {
    ExtractBootcamp()
}
