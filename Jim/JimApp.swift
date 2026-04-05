//
//  JimApp.swift
//  Jim
//
//  Created by Michael Chang on 1/25/26.
//

import SwiftData
import SwiftUI

@main
struct JimApp: App {
    let container: ModelContainer

    init() {
        do {
            container = try ModelContainer(for: Workout.self)
        } catch {
            fatalError("Failed to create ModelContainer: \(error)")
        }
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(container)
    }
}
