//
//  Player.swift
//  UFC Tracker
//
//  Created by Parker Engelson on 11/29/26.
//  Holds player object for initialization

import Foundation
import SwiftData

@Model
class Player {
    var playerName: String
    var wins: Int
    var losses: Int
    var elo: Int
    // base variables for player object
    init(playerName: String) {
        self.playerName = playerName
        self.wins = 0
        self.losses = 0
        self.elo = 1000
        //initializes base settings for new player
    }
}
