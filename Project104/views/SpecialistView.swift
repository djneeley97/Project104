//
//  SpecialistView.swift
//  Project104
//
//  Created by daniel neeley on 10/13/25.
//

import SwiftUI

struct SpecialistView: View {
    
    let specialists: [Specialist] = [
        Specialist()
    ]
    
    var body: some View {
        NavigationStack{
            ZStack{
                Color.background
                    .ignoresSafeArea()
                
                VStack(spacing: 40){
                    Text("Find your \n Top Specialist")
                        .font(.title)
                        .multilineTextAlignment(.center)
                        .foregroundStyle(Color.white)
                        .fontWeight(.bold)
                    
                    TextField("Search for beauty specialist", text: .constant(""))
                        .padding()
                        .background(Color.white)
                        .cornerRadius(10)
                }
                .padding(.horizontal, 40)
                
                
                VStack{
                    
                    VStack{
                        
                        HStack{
                            Text("Categories")
                                .font(.title2)
                                .fontWeight(.bold)
                            
                            Spacer()
                            
                            NavigationLink(destination: TopSpecialistView()) {
                                Text("See all")
                                    .foregroundStyle(Color.background)
                                    .font(.headline)
                            }
                        }
                        .padding()
                        
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack (spacing: 20){
                                CategoryCardView(icon: "hand.raised", title: "Nails")
                                
                                CategoryCardView(icon: "eye", title: "Lashes")
                                
                                CategoryCardView(icon: "wind", title: "hair")
                                
                                CategoryCardView(icon: "hands.and.sparkles", title: "massage")
                                
                                CategoryCardView(icon: "face.smiling", title: "facial")
                            }
                        }
                        .padding(.horizontal)
                    }
                    
                    
                    VStack{
                            Text("Top Specialists")
                                .font(.title2)
                                .fontWeight(.bold)
                                .padding()
                            ScrollView{
                                VStack(spacing: 0){
                                    SpecialistCardView()
                                    SpecialistCardView()
                                    SpecialistCardView()
                                    SpecialistCardView()
                                    SpecialistCardView()
                                    SpecialistCardView()
                                }
                            }
                        
                    }
                }
                .padding()
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .background(Color.surface)
                
            }// main vstack
        }
    }
}

#Preview {
    SpecialistView()
}
