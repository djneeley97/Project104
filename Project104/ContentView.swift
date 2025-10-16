//
//  ContentView.swift
//  Project104
//
//  Created by daniel neeley on 10/6/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Text("Goal Achieved!")
                .font(Font.largeTitle)
                .multilineTextAlignment(.center)
                .padding()
            Text("10,000 Steps")
                .font(.title)
                .padding()
            
            Text("500 Calories")
            
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

