//
//  PoliciesShuffle.swift
//  Secret Hitler
//
//  Created by owner on 10/7/25.
//

import Foundation

struct PoliciesShuffle {
    static func generateDeck() -> [PolicyType] {
        var policies: [PolicyType] = []

        // Add 6 liberal policies
        policies += Array(repeating: .liberal, count: 6)

        // Add 11 fascist policies
        policies += Array(repeating: .fascist, count: 11)

        // Shuffle and return
        return policies.shuffled()
    }
}
