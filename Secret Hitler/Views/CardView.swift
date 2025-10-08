//
//  CardView.swift
//  Secret Hitler
//
//  Created by owner on 10/7/25.
//
import SwiftUI

enum CardType {
    case role(RoleType)
    case policy(PolicyType)
}

enum RoleType: String {
    case liberal = "Liberal"
    case fascist = "Fascist"
    case hitler = "Hitler"
}

enum PolicyType: String {
    case liberal = "LiberalPolicy"
    case fascist = "FascistPolicy"
}

struct CardView: View {
    let type: CardType
    @State private var flipped = false

    var frontImageName: String {
        switch type {
        case .role(let role):
            return role == .hitler ? "Fascist" : role.rawValue
        case .policy(let policy):
            return policy.rawValue
        }
    }

    var body: some View {
        ZStack {
            Image(flipped ? frontImageName : "StartGame")
                .resizable()
                .scaledToFit()
                .frame(width: 180, height: 260)
                .cornerRadius(10)
                .shadow(radius: 5)
        }
        .onTapGesture {
            withAnimation(.easeInOut(duration: 0.6)) {
                flipped.toggle()
            }
        }
    }
}

#Preview {
    VStack {
        CardView(type: .role(.liberal))
        CardView(type: .policy(.fascist))
    }
}
