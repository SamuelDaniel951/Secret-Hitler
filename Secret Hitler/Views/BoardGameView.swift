//
//  BoardGameView.swift
//  Secret Hitler
//
//  Created by owner  on 10/7/25.
//

import SwiftUI

struct BoardGameView: View {
    @EnvironmentObject var store: GameStore

    var body: some View {
        VStack {
            // Top Right: Round label
            HStack {
                Spacer()
                Text("Round \(store.round)")
                    .font(.headline)
                    .padding()
            }

            // Action Buttons
            HStack(spacing: 20) {
                Button(action: {
                    store.chancellorSelected.toggle()
                }) {
                    Label("Select Chancellor", systemImage: store.chancellorSelected ? "checkmark.circle.fill" : "circle")
                }

                Button(action: {
                    store.votePassed.toggle()
                }) {
                    Label("Vote", systemImage: store.votePassed ? "checkmark.circle.fill" : "circle")
                }
            }
            .padding()

            // Policy Cards Area
            if store.chancellorSelected && store.votePassed {
                Text(store.discardedPolicy == nil ? "President pick one policy to discard" : "Pass to your Chancellor")
                    .font(.subheadline)
                    .padding()

                HStack(spacing: 20) {
                    ForEach(0..<3, id: \.self) { index in
                        ZStack {
                            Image(store.flippedStates[index] ? store.currentPolicies[index].rawValue : "StartGame")
                                .resizable()
                                .frame(width: 100, height: 150)
                                .cornerRadius(8)
                                .shadow(radius: 5)
                                .onTapGesture {
                                    store.flippedStates[index].toggle()
                                }

                            if store.discardedPolicy == nil {
                                VStack {
                                    Spacer()
                                    HStack {
                                        Spacer()
                                        Button(action: {
                                            store.discardPolicy(store.currentPolicies[index])
                                        }) {
                                            Image(systemName: "trash")
                                                .foregroundColor(.red)
                                                .padding(6)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }

            // Policy Track
            HStack(spacing: 10) {
                ForEach(0..<6, id: \.self) { index in
                    if index < store.passedPolicies.count {
                        Image(store.passedPolicies[index].rawValue)
                            .resizable()
                            .frame(width: 60, height: 90)
                    } else {
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.gray, lineWidth: 2)
                            .frame(width: 60, height: 90)
                    }
                }
            }
            .padding(.top, 30)
        }
    }
}
