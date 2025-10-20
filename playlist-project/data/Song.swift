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
    var duration : Int
}

