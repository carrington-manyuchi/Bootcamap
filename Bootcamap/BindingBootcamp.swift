//
//  BindingBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/27.
//

import SwiftUI

struct BindingBootcamp: View {
    @State var backgroundColor: Color = .green
    @State var title: String = "This is the Title"
    
    var body: some View {
        ZStack {
            backgroundColor
                .ignoresSafeArea()
            
            VStack {
                Text(title)
                    .foregroundStyle(.white)
                    .font(.title2)
                
                ButtonView(backgroundColor: $backgroundColor, title: $title)
            }
        }
    }
}

#Preview {
    BindingBootcamp()
}

struct ButtonView: View {
    @Binding var backgroundColor: Color
    @Binding var title: String
    @State var buttonColor: Color = .blue
    var body: some View {
        Button {
            backgroundColor = .orange
            buttonColor = .purple
            title = "NEW TITLE"
        } label: {
            Text("Button")
                .foregroundStyle(.white)
                .fontWeight(.semibold)
                .padding()
                .background(buttonColor)
                .cornerRadius(12)
                .shadow(radius: 5)
        }
    }
}
  
