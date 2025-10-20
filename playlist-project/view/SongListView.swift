//
//  SongListView.swift
//  playlist-project
//
//  Created by Eliot BERTHOMIER on 20/10/2025.
//

import SwiftUI

struct SongListView: View {
    
    @StateObject var songRepository = Injector.songRepository
    
    @State private var sortTitle = false
    @State private var sortArtist = false
    @State private var sortDuration = false
    
    @State private var titleOrder: SortOrder = .none
    @State private var artistOrder: SortOrder = .none
    @State private var durationOrder: SortOrder = .none
    
    
    var body: some View {
            VStack {
                HStack {
                    Button {
                        titleOrder.toggle()
                        //sortSongs()
                    } label: {
                        Label("Title", systemImage: systemImageForSort(titleOrder))
                            .frame(maxWidth: .infinity)
                            .lineLimit(1)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.accentColor)
                    
                    Button {
                        artistOrder.toggle()
                        //sortSongs()
                    } label: {
                        Label("Artist", systemImage: systemImageForSort(artistOrder))
                            .frame(maxWidth: .infinity)
                            .lineLimit(1)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.accentColor)
                    
                    Button {
                        durationOrder.toggle()
                        //sortSongs()
                    } label: {
                        Label("Time", systemImage: systemImageForSort(durationOrder))
                            .frame(maxWidth: .infinity)
                            .lineLimit(1)
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.accentColor)
                    
                }.padding()
                
                
                // $ == enveloppe
                List($songRepository.songs) { $song in
                    SongView(song: $song)
                        .listRowSeparator(.hidden)
                }
                
            }
            .padding()
        }
    
    private func systemImageForSort(_ order: SortOrder) -> String {
        switch order {
        case .none:
            return "arrow.up.arrow.down"     // neutre
        case .ascending:
            return "arrow.up"                 // tri croissant
        case .descending:
            return "arrow.down"               // tri décroissant
        }
    }

//    private func sortSongs() {
//        switch sortOrder {
//        case .none:
//            songRepository.songs.sort { $0.id < $1.id } // ou ordre par défaut
//        case .ascending:
//            songRepository.songs.sort { $0.title < $1.title }
//        case .descending:
//            songRepository.songs.sort { $0.title > $1.title }
//        }
//    }
}


enum SortOrder {
    case none
    case ascending
    case descending
    
    mutating func toggle() {
        switch self {
        case .none:
            self = .ascending
        case .ascending:
            self = .descending
        case .descending:
            self = .none
        }
    }
}

#Preview {
    SongListView()
}

