//
//  GameStartView.swift
//  Secret Hitler
//
//  Created by owner on 10/7/25.
//

import SwiftUI

struct GameStartView: View {
    @State private var bounce = false
    @State private var showCollectPlayer = false

    var body: some View {
        ZStack {
            VStack {
                Spacer()
                
                Image("StartGame")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 200)
                    .scaleEffect(bounce ? 1.1 : 1.0)
                    .animation(
                        .easeInOut(duration: 0.6)
                            .repeatForever(autoreverses: true),
                        value: bounce
                    )
                
                Spacer()
                
                Button("Begin") {
                    showCollectPlayer = true
                }
                .padding()
                .background(Color.white.opacity(0.9))
                .cornerRadius(10)
                .font(.title2)
                
                Spacer().frame(height: 50)
            }
        }
        .onAppear { bounce = true }
        .fullScreenCover(isPresented: $showCollectPlayer) {
            CollectPlayerView()
        }
    }
}

#Preview {
    GameStartView()
}
