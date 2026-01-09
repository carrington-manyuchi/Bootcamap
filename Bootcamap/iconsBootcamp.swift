//
//  iconsBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/26.
//

import SwiftUI

struct iconsBootcamp: View {
    var body: some View {
       Image(systemName: "heart.fill")
            .resizable()
            .scaledToFit()
           // .font(.system(size: 200))
            .foregroundStyle(.red)
            .frame(width: 200, height: 200)
    }
}

#Preview {
    iconsBootcamp()
}
