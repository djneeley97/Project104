//
//  StepsView.swift
//  Project104
//
//  Created by daniel neeley on 10/8/25.
//

import SwiftUI

struct StepsView: View {
    var body: some View {
        
        ZStack{
            Color.purple.opacity(0.8)
                .ignoresSafeArea()
         
            VStack(spacing: 40){
                Text("Goal Achieved! \n Share with friends")
                    .multilineTextAlignment(.center)
                    .font(.system(size: 32, weight: .bold))
                    .foregroundStyle(Color.white.opacity(0.9))
                
                VStack(spacing: 16){
                    
                    HStack{
                        Image("picture")
                            .resizable()
                            .scaledToFill()
                            .frame(width: 40, height: 40)
                            .clipShape(.circle)
                            .padding(.vertical)
                        
                        Text("Daniel")
                            .font(.system(size: 16, weight: .bold))
                        
                        Spacer()
                        
                        Image(systemName: "waveform.path.ecg")
                            .font(.system(size: 24))
                            .foregroundStyle(Color.purple)
                    }//hstack picture
                    .padding(.horizontal)
                    
                    ZStack{
                        Circle()
                            .stroke(lineWidth: 12)
                            .foregroundStyle(Color.purple.opacity(0.5))
                            
                        Circle()
                            .trim(from: 0, to: 0.5)
                            .stroke(lineWidth: 12)
                            .rotationEffect(.degrees(-90))
                            .foregroundStyle(Color.purple)
                        
                        VStack{
                            Image(systemName: "figure.walk")
                                .font(.system(size: 32))
                                .foregroundStyle(Color.gray)
                            
                            Text("5,000")
                                .font(.system(size: 32, weight: .bold))
                            
                            Text("Steps Today")
                                .font(.system(size: 14))
                                .foregroundStyle(Color.gray)
                            
                        }//vstack steps
                        
                    }//Zstack circle
                    .frame(width: 200)
                    .padding()
                    
                    HStack{
                        VStack{
                            Text("1,300 cal")
                                .font(.system(size:16, weight: .bold))
                            Text("cal burned")
                                .font(.system(size: 14))
                                .foregroundStyle(Color.gray)
                        }
                        
                        Spacer()
                        Divider()
                            .frame(height: 40)
                        Spacer()
                        
                        VStack{
                            Text("8,000 cal")
                                .font(.system(size:16, weight: .bold))
                            Text("Daily goal")
                                .font(.system(size: 14))
                                .foregroundStyle(Color.gray)
                        }
                    }.padding()
                }//Vstack card
                .background(Color.black)
                .cornerRadius(16)
                .shadow(radius: 8)
                .padding(24)
                
                HStack{
                    VStack{
                        Text("Use our hashtag #momotaro on Instagram and X")
                            .font(.system(size:13, weight: .bold))
                            

                        Button("Share to friends") {
                            
                        }
                        .font(.system(size: 20, weight: .bold))
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.purple.opacity(0.9))
                        .foregroundColor(.white)
                        .cornerRadius(40)
                        .padding()

                        Text("Not Now")
                    }
                }
            }//vstack main
        }//zstack
    }//body
}//stepsview

#Preview {
    StepsView()
}
