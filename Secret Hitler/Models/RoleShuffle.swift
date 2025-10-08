//
//  RoleShuffle.swift
//  Secret Hitler
//
//  Created by owner on 10/7/25.
//

import Foundation

struct RoleShuffle {
    static func generateRoles(for playerCount: Int) -> [RoleType] {
        var roles: [RoleType] = []

        switch playerCount {
        case 5:
            roles = [.hitler, .fascist, .liberal, .liberal, .liberal]
        case 6:
            roles = [.hitler, .fascist, .liberal, .liberal, .liberal, .liberal]
        case 7:
            roles = [.hitler, .fascist, .fascist, .liberal, .liberal, .liberal, .liberal]
        case 8:
            roles = [.hitler, .fascist, .fascist, .liberal, .liberal, .liberal, .liberal, .liberal]
        case 9:
            roles = [.hitler, .fascist, .fascist, .fascist, .liberal, .liberal, .liberal, .liberal, .liberal]
        case 10:
            roles = [.hitler, .fascist, .fascist, .fascist, .liberal, .liberal, .liberal, .liberal, .liberal, .liberal]
        default:
            break // Do nothing if playerCount is out of range
        }

        return roles.shuffled()
    }
}
