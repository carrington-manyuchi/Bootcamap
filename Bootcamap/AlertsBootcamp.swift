//
//  AlertsBootcamp.swift
//  Bootcamap
//
//  Created by Manyuchi, Carrington C on 2025/10/14.
//

import SwiftUI

struct AlertsBootcamp: View {
    
    @State var showAlert: Bool = false
    var body: some View {
        Button("Click Here") {
            showAlert.toggle()
        }
    }
}

#Preview {
    AlertsBootcamp()
}
