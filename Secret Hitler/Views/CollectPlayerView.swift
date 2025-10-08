//
//  CollectPlayerView.swift
//  Secret Hitler
//
//  Created by owner on 10/7/25.
//

import SwiftUI

struct CollectPlayerView: View {
    @EnvironmentObject var store: GameStore

    @State private var selectedPlayerCount = 5
    @State private var startGame = false

    var body: some View {
        ZStack {
            Image("StartGame")
                .resizable()
                .scaledToFill()
                .ignoresSafeArea()

            VStack(spacing: 20) {
                Text("How many players?")
                    .font(.title)
                    .bold()
                    .foregroundColor(.white)
                    .shadow(radius: 2)

                Picker("Player Count", selection: $selectedPlayerCount) {
                    ForEach(5...10, id: \.self) { number in
                        Text("\(number)").tag(number)
                    }
                }
                .pickerStyle(.menu)
                .padding()
                .background(Color.white.opacity(0.8))
                .cornerRadius(10)

                Button("Start") {
                    store.startGame(with: selectedPlayerCount)
                    startGame = true
                }
                .padding()
                .background(Color.white.opacity(0.9))
                .cornerRadius(10)
                .font(.headline)
            }
            .padding()
        }
        .fullScreenCover(isPresented: $startGame) {
            RoleAssignmentView()
        }
    }
}
