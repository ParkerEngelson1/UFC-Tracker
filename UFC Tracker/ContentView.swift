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
            ForEach(players) { player in
                Text(player.playerName)
                // prints list of players
            }
        }
        .padding()
    }
}

#Preview {
    ContentView(context: try! ModelContainer(for: Player.self).mainContext) // pulls up context
   }
