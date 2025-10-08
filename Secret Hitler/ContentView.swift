//
//  ContentView.swift
//  Secret Hitler
//
//  Created by owner on 10/7/25.
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var store: GameStore

    var body: some View {
        GameStartView()
    }
}

#Preview {
    ContentView()
        .environmentObject(GameStore())
}
