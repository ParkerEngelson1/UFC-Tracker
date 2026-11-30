//
//  ContentView.swift
//  UFC Tracker
//
//  Created by Parker Engelson on 11/29/26.
//

import SwiftUI
import SwiftData
struct ContentView: View {
    let context: ModelContext
    @State private var showingAddPlayer = false
    @Query private var players: [Player]
    //array of player objects
    var body: some View {
        VStack {
            Button("Add Player") {
                showingAddPlayer = true
            }
            // check
            .sheet(isPresented: $showingAddPlayer) {
                NavigationStack {
                    AddPlayerView(context: context)
                }
            }
            //pulls up navstack and ability to add new player
            List {
                ForEach(players) { player in
                    Text(player.playerName)
                    // prints list of players
                }
                .onDelete(perform: deletePlayer)
            }
            // puts everything in a list structure allowing for a swipe delete
        }
    }
    
    func deletePlayer(at offsets: IndexSet) {
        for index in offsets {
            let player = players[index]
            context.delete(player)
        }
        try? context.save()
    }
    //ChatGPT: "Make me a func that will delete a player object"
    // deletes player from array holding the list
}

#Preview {
    ContentView(context: try! ModelContainer(for: Player.self).mainContext) // pulls up context
}
