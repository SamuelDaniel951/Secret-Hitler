//
//  RoleAssignmentView.swift
//  Secret Hitler
//
//  Created by owner on 10/7/25.
//

import SwiftUI

struct RoleAssignmentView: View {
    @EnvironmentObject var store: GameStore

    @State private var currentIndex = 0
    @State private var flipped = false
    @State private var showBoardGame = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(spacing: 30) {
                Spacer()

                Image(flipped ? roleImage : "StartGame")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 200, height: 280)
                    .cornerRadius(10)
                    .shadow(radius: 10)
                    .onTapGesture {
                        withAnimation(.easeInOut(duration: 0.6)) {
                            if flipped {
                                moveToNext()
                            } else {
                                flipped = true
                            }
                        }
                    }

                Text(
                    flipped
                    ? (currentIndex == store.roles.count - 1 ? "Tap to start game" : "Tap and give to the next person")
                    : "Tap to reveal role"
                )
                .font(.title2)
                .foregroundColor(.white)

                Spacer()
            }
            .fullScreenCover(isPresented: $showBoardGame) {
                BoardGameView()
            }
        }
    }

    var roleImage: String {
        let role = store.roles[currentIndex]
        return role == .hitler ? "Fascist" : role.rawValue
    }

    func moveToNext() {
        if currentIndex < store.roles.count - 1 {
            currentIndex += 1
            flipped = false
        } else {
            showBoardGame = true
        }
    }
}
