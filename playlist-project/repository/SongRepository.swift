//
//  SongRepository.swift
//  playlist-project
//
//  Created by Eliot BERTHOMIER on 17/10/2025.
//
import Foundation
// J'expose une liste [] de songs en lecture
protocol SongRepository : ObservableObject{
    var songs : [Song] {get}
}
