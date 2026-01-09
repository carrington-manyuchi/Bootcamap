//
//  SheetsBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/30.
//

import SwiftUI

struct SheetsBootcamp: View {
    @State var showSheet = false
    
    var body: some View {
        ZStack {
            Color.green.edgesIgnoringSafeArea(.all)
            VStack {
                Button {
                    showSheet.toggle()
                } label: {
                    Text("Button")
                        .padding(20)
                        .foregroundStyle(.green)
                        .font(.headline)
                        .background(Color.white.cornerRadius(10))
                }
                .sheet(isPresented: $showSheet) {
                    SecondScreen()
                }

            }
        }
    }
}

#Preview {
    SheetsBootcamp()
}

struct SecondScreen: View {
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            Color.red.edgesIgnoringSafeArea(.all)
            VStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "xmark")
                        .padding(20)
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                }
            }
        }
    }
}
