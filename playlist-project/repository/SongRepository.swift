//
//  SongRepository.swift
//  playlist-project
//
//  Created by Eliot BERTHOMIER on 17/10/2025.
//

// J'expose une liste [] de songs en lecture
protocol SongRepository {
    var songs : [Song] {get}
}
