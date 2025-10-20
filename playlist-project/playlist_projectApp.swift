//
//  playlist_projectApp.swift
//  playlist-project
//
//  Created by Eliot BERTHOMIER on 17/10/2025.
//

import SwiftUI

@main //Pour indiquer l'entry point
struct playlist_projectApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                SongListView()
            }
            
        }
    }
}
