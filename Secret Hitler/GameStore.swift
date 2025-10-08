//
//  GameStore.swift
//  Secret Hitler
//
//  Created by owner on 10/7/25.
//

import SwiftUI

class GameStore: ObservableObject {
    // Game setup
    @Published var playerCount: Int = 5
    @Published var roles: [RoleType] = []
    @Published var policies: [PolicyType] = []

    // Game progress
    @Published var round: Int = 1
    @Published var passedPolicies: [PolicyType] = []

    // For policy draw per round
    @Published var currentPolicies: [PolicyType] = []
    @Published var flippedStates: [Bool] = [false, false, false]
    @Published var discardedPolicy: PolicyType? = nil

    // Chancellor + Vote checkboxes
    @Published var chancellorSelected = false
    @Published var votePassed = false

    func startGame(with playerCount: Int) {
        self.playerCount = playerCount
        self.roles = RoleShuffle.generateRoles(for: playerCount)
        self.policies = PoliciesShuffle.generateDeck()
        self.round = 1
        self.passedPolicies = []
        drawNextPolicies()
    }

    func drawNextPolicies() {
        guard policies.count >= 3 else { return }

        currentPolicies = Array(policies.prefix(3))
        policies.removeFirst(3)
        flippedStates = [false, false, false]
        discardedPolicy = nil
    }

    func discardPolicy(_ policy: PolicyType) {
        discardedPolicy = policy
        currentPolicies.removeAll { $0 == policy }
        flippedStates = [false, false]
        if let finalPolicy = currentPolicies.first {
            passedPolicies.append(finalPolicy)
        }
        round += 1
        chancellorSelected = false
        votePassed = false
        drawNextPolicies()
    }
}
