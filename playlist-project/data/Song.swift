//
//  Song.swift
//  playlist-project
//
//  Created by Eliot BERTHOMIER on 17/10/2025.
//
import Foundation

struct Song : Identifiable{
    let id = UUID()
    var title : String
    var artist : String
    var album : String
    var duration : Int
    var selected : Bool = false
    
}

// formatDuration formats the input duration in seconds to a min:sec format
// J'ai mis un _ devant le label du paramètre seconds pour ne pas avoir à le spécifier lors de l'appel
func formatDuration(_ seconds: Int) -> String {
    let minutes = seconds / 60
    let remainingSeconds = seconds % 60
    return String(format: "%d:%02d", minutes, remainingSeconds)
}

