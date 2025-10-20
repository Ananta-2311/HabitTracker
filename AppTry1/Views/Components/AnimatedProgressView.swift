//
//  AnimatedProgressView.swift
//  AppTry1
//
//  Created by Ananta Aryal on 10/18/25.
//

import SwiftUI

struct AnimatedProgressView: View {
    let progress: Double
    let color: Color
    let height: CGFloat
    @State private var animatedProgress: Double = 0
    
    init(progress: Double, color: Color, height: CGFloat = 8) {
        self.progress = progress
        self.color = color
        self.height = height
    }
    
    var body: some View {
        GeometryReader { geometry in
            ZStack(alignment: .leading) {
                // Background
                RoundedRectangle(cornerRadius: height / 2)
                    .fill(Color.gray.opacity(0.3))
                    .frame(height: height)
                
                // Progress bar
                RoundedRectangle(cornerRadius: height / 2)
                    .fill(
                        LinearGradient(
                            colors: [color, color.opacity(0.8)],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(width: geometry.size.width * animatedProgress, height: height)
                    .animation(.easeInOut(duration: 1.0), value: animatedProgress)
            }
        }
        .frame(height: height)
        .onAppear {
            withAnimation(.easeInOut(duration: 1.0)) {
                animatedProgress = progress
            }
        }
        .onChange(of: progress) { newValue in
            withAnimation(.easeInOut(duration: 0.5)) {
                animatedProgress = newValue
            }
        }
    }
}

struct PulsingButton: View {
    let action: () -> Void
    let icon: String
    let color: Color
    @State private var isPulsing = false
    
    var body: some View {
        Button(action: action) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
                .scaleEffect(isPulsing ? 1.1 : 1.0)
                .animation(.easeInOut(duration: 0.6).repeatForever(autoreverses: true), value: isPulsing)
        }
        .onAppear {
            isPulsing = true
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        AnimatedProgressView(progress: 0.7, color: .blue)
            .frame(height: 20)
        
        PulsingButton(action: {}, icon: "heart.fill", color: .red)
    }
    .padding()
}
