//
//  ButtonsBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/27.
//

import SwiftUI

struct ButtonsBootcamp: View {
    
    @State var text: String = "This is my title"
    var body: some View {
        VStack {
            Text(text)
            
            Button("Press Me!") {
                self.text = "Button was pressed"
            }
            .accentColor(.red)
            .tint(.green)
            
            Button {
                self.text = "Button number 2 was pressed"
            } label: {
                Text("Button")
                    .font(.headline)
                    .fontWeight(.semibold)
                    .foregroundStyle(.white)
                    .padding()
                    .padding(.horizontal, 32)
                    .background(
                        Color.blue
                            .cornerRadius(10)
                            .shadow(radius: 5)
                    )
            }
            
            Button {
                self.text = "Button number 3 was pressed"
            } label: {
                Circle()
                    .fill(.white)
                    .frame(width: 80, height: 80)
                    .shadow(radius: 5)
                    .overlay {
                        Image(systemName: "heart.fill")
                            .font(.largeTitle)
                            .foregroundStyle(.primary)
                    }
            }

            Button {
                self.text = "Button number 4 was pressed"
            } label: {
                Text("Finish".uppercased())
                    .font(.caption)
                    .bold()
                    .foregroundStyle(.gray)
                    .padding()
                    .padding(.horizontal, 30)
                    .background(
                        Capsule()
                            .stroke(.gray, lineWidth: 2)
                    )
            }


        }
    }
}

#Preview {
    ButtonsBootcamp()
}
