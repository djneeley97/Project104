//
//  CategoryCardView.swift
//  Project104
//
//  Created by daniel neeley on 10/13/25.
//

import SwiftUI

struct CategoryCardView: View {
    let icon: String
    let title: String
    
    var body: some View {
        VStack{
            Image(systemName: icon)
                .resizable()
                .scaledToFit()
                .frame(width: 30, height: 30)
                .padding()
                .background(Color.background)
                .clipShape(Circle())
                .foregroundStyle(Color.surface)
            
            Text(title)
                .font(.headline)
                .multilineTextAlignment(.center)
        }
        .frame(width: 80)
    }
}

#Preview {
    CategoryCardView(icon: "star", title: "Title")
}
