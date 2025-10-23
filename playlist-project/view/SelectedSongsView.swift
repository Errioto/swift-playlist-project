//
//  SelectedSongsView.swift
//  playlist-project
//
//  Created by Eliot BERTHOMIER on 22/10/2025.
//

import SwiftUI

struct SelectedSongsView: View {
    var selectedSongs: [Song] // plus besoin de @Binding
    
    var playlistText: String {
        selectedSongs.map { $0.formattedLine }.joined(separator: "\n")
    }

    
    var body: some View {
        VStack {
            Text("Playlist")
                .lineLimit(1)
                .truncationMode(.tail)
                .frame(maxWidth: .infinity, alignment: .center)
                .font(.system(size: 30, weight: .ultraLight))
                .padding(.top, 10)
            
            if selectedSongs.isEmpty {
                Text("No songs selected")
                    .foregroundColor(.gray)
            } else {
                VStack {
                    ScrollView(showsIndicators: false) {
                        Text(playlistText)
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding()
                    .background(Color(.systemGray6))
                    .mask(RoundedRectangle(cornerRadius: 15))
                    
                   
                }.padding()
            }
        }
        .navigationTitle("Back To Selection").frame(alignment: .leading)
        
        VStack(alignment: .leading, spacing: 16.0) {
            Image("note")
                .resizable()
                .frame(maxWidth: 100, maxHeight: 100)
                .padding()
        }
            .background(Color(.systemGray6))
            .mask(RoundedRectangle(cornerRadius: 15))
            .padding()
        
        Spacer(minLength: 30)
        
        ShareLink(item: playlistText) {
            Label("Share Playlist", systemImage: "square.and.arrow.up")
        }
        .buttonStyle(.borderedProminent)
        
        
        
        
    }
    /// sendData -> send playlist to desired format (.txt, messages)
    func sendData(){
        
    }
}

extension Song {
    var formattedLine: String {
        // Format lisible pour chaque chanson
        let minutes = duration / 60
        let seconds = duration % 60
        return "\(title) – \(artist) (\(minutes):\(String(format: "%02d", seconds)))"
    }
}

    

#Preview {
    
    let mockSongs = [
        Song(
            title: "Dreams",
            artist: "Fleetwood Mac",
            album: "Rumours",
            duration: 257
        ),
        Song(
            title: "Dreams",
            artist: "Fleetwood Mac",
            album: "Rumours",
            duration: 257
        ),
        Song(
            title: "Dreams",
            artist: "Fleetwood Mac",
            album: "Rumours",
            duration: 257
        )
        ]

        SelectedSongsView(selectedSongs: mockSongs)
}
