//
//  SpecialistCardView.swift
//  Project104
//
//  Created by daniel neeley on 10/13/25.
//

import SwiftUI

struct SpecialistCardView: View {
    var body: some View {
        HStack(alignment: .center, spacing: 12){
            Image("picture")
                .resizable()
                .frame(width: 60, height: 60)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4){
                Text("name")
                    .font(.headline)
                    .foregroundColor(.background)
                
                Text("specialty")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Text("price")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            VStack(alignment: .center, spacing: 6){
                HStack(spacing:2) {
                    Image(systemName: "star.fill")
                        .foregroundColor(.orange)
                        .font(.subheadline)
                        
                    Text("4.5")
                        .font(.subheadline)
                        .foregroundColor(.background)
                        .padding(1)
                }
                
                Button(action:{}) {
                    Text("Book")
                        .font(.subheadline)
                        .fontWeight(.semibold)
                        .padding(8)
                        .background(Color.background)
                        .foregroundColor(.white)
                        .cornerRadius(6)
                }
            }
        }
        .padding()
        .background(Color.surface)
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 9, x:5, y:5)
        .padding()
    }
}

#Preview {
    SpecialistCardView()
}
