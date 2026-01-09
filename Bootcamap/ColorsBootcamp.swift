//
//  ColorsBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/09/26.
//

import SwiftUI

struct ColorsBootcamp: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 25)
            .fill(Color(UIColor.secondarySystemBackground))
            .frame(width: 300, height: 200)
    }
}

#Preview {
    ColorsBootcamp()
}
