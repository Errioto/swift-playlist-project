//
//  SongDetailsView.swift
//  playlist-project
//
//  Created by Eliot BERTHOMIER on 20/10/2025.
//

import SwiftUI

struct SongDetailsView: View {
    @Binding var song : Song
    @State private var durationText: String = ""
    
    var body: some View {
        Form {
            Section {
                TextField("Title", text: $song.title)
            }
            
            Section {
                TextField("Artist", text: $song.artist)
            }
            
            Section {
                TextField("Duration", text: $durationText)
            }
        }
        .navigationTitle("Song Details")
        .onAppear {
                durationText = formatDuration(song.duration)
            }
        .onChange(of: durationText) { newValue in
                    // Met à jour le modèle si l'utilisateur change la durée
                    let components = newValue.split(separator: ":").map { Int($0) ?? 0 }
                    if components.count == 2 {
                        song.duration = components[0] * 60 + components[1]
                    }
                }
   
        
    }
}

#Preview {
    SongDetailsView(song: .constant(Song(title: "Love Is a long Road", artist: "Tom Petty", duration: 247)))
}
