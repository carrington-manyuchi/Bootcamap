//
//  TextFieldBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/10/14.
//

import SwiftUI

struct TextFieldBootcamp: View {
    @State private var textFieldText = ""
    @State var dataArray: [String] = []
    
    var body: some View {
        NavigationStack {
            TextField("Type something here...", text: $textFieldText)
                .padding()
                .font(.headline)
                .background(
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color.gray.opacity(0.1))
                )
            
            Button {
                if textIAppropiate() {
                    saveText()
                }
            } label: {
                Text("Save")
                    .padding()
                    .frame(maxWidth: .infinity)
                    .foregroundStyle(.white)
                    .font(.headline)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(textIAppropiate() ? .blue : .gray.opacity(0.3))
                            .font(.headline)
                    )
            }
            .disabled(!textIAppropiate())
            
            ForEach(dataArray, id: \.self) { data in
                Text(data)
            }
            Spacer()

        }
    }
    
    func saveText() {
        dataArray.append(textFieldText)
        textFieldText = ""
    }
    
    func textIAppropiate() -> Bool {
        if textFieldText.count > 3 {
            return true
        }
        return false
    }
}

#Preview {
    TextFieldBootcamp()
        .padding()
}
