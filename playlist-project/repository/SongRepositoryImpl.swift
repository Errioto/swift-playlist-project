//
//  SongRepositoryImpl.swift
//  playlist-project
//
//  Created by Eliot BERTHOMIER on 17/10/2025.
//
import Foundation
import Combine

class SongRepositoryImpl : SongRepository {
    
    @Published var songs = [
        Song(title : "Piano Concerto N°2 in C Minor, I. Moderato", artist: "Rachmaninoff", duration: 600),
        Song(title : "Piano Concerto N°2 in C Minor, II. Adagio", artist: "Rachmaninoff", duration: 655),
        Song(title : "Piano Concerto N°2 in C Minor, III. Allegro", artist: "Rachmaninoff", duration: 644),
        Song(title : "Rocket Queen", artist: "Gun N' Roses", duration: 373),
        Song(title : "Good Times Roll", artist: "The Cars", duration: 226),
        Song(title : "Love Is a long Road", artist: "Tom Petty", duration: 247)
    ]
}
