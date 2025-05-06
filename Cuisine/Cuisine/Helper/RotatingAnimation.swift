//
//  RotatingAnimation.swift
//  Cuisine
//
//  Created by posin piyapitakwong on 4/5/2568 BE.
//

import SwiftUI

struct RotatingAnimation: View {
        @State private var rotation: Double = 0
    
        var body: some View {
            VStack {
                Circle()
                    .frame(width: 120, height: 120)
                    .foregroundStyle(Color.blue)
                    .overlay(
                        Text("🍽️")
                            .font(.system(size: 48))
                            .fontWeight(.black)
                            .foregroundStyle(.white)
                    )
                    .rotationEffect(.degrees(rotation))
                    .onAppear {
                        withAnimation(.linear(duration: 6).repeatForever(autoreverses: false)){
                            rotation = 360
                    }
                }
            }
            .padding()
        }
}

#Preview {
    RotatingAnimation()
}
