//
//  logoView.swift
//  caritas
//
//  Created by Angela Pesina on 26/08/24..
//

import SwiftUI

struct logoView: View {
    var body: some View {
        Image("logo")
        .resizable(resizingMode: .stretch)
        .aspectRatio(contentMode: .fit)
        .frame(width: 200)
        
        Spacer()
    }
}

#Preview {
    logoView()
}
