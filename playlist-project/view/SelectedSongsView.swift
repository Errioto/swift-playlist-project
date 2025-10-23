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
                    .frame(alignment: .center)
                    .padding()
                    .background(Color(.systemGray6))
                    .mask(RoundedRectangle(cornerRadius: 15))
                    
                    Spacer(minLength: 30)
                }
            }
        }
        .navigationTitle("Back To Selection").frame(alignment: .leading)
        
        VStack(alignment: .leading, spacing: 16.0) {
            Image("note")
                .resizable()
                .frame(width: 200, height: 200)
                .padding()
        }.background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 24.0))
            .shadow(radius: 8)
        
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
            Song(title: "Let It Be", artist: "The Beatles", duration: 243, selected: true),
            Song(title: "Bohemian Rhapsody", artist: "Queen", duration: 354, selected: true),
            Song(title: "Imagine", artist: "John Lennon", duration: 187, selected: true)
        ]

        SelectedSongsView(selectedSongs: mockSongs)
}
