//
//  AddPlayerView.swift
//  UFC Tracker
//
//  Created by Parker Engelson on 11/29/26.
// creates a page for adding new players to database, uses player object.

import SwiftUI
import SwiftData

struct AddPlayerView: View {
    let context: ModelContext
    @State private var playerName = ""
    // player name ex: "parker" or "eric"
    var body: some View {
        VStack{
            TextField("Name", text: $playerName)
            Button("Add Player") {
                let player = Player(playerName: playerName)
                context.insert(player)
                try? context.save()
                // creates player object and attempts save to data base, if it fails doesnt matter for now it just keeps running
            }
        }
    }
}
