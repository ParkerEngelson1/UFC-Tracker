//
//  UFC_TrackerApp.swift
//  UFC Tracker
//
//  Created by Parker Engelson on 11/29/26.
//

import SwiftUI
import SwiftData

@main
struct UFC_TrackerApp: App {
    private let container: ModelContainer

    init() {
        container = try! ModelContainer(for: Player.self)
    }

    var body: some Scene {
        WindowGroup {
            ContentView(context: container.mainContext)
        }
        .modelContainer(container)
    }
}
