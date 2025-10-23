//
//  SongDetailsView.swift
//  playlist-project
//
//  Created by Eliot BERTHOMIER on 20/10/2025.
//

import SwiftUI

struct SongDetailsView: View {
    @Binding var song: Song
        
        @State private var minutes: Int = 0
        @State private var seconds: Int = 0
        
        var body: some View {
            
            Form {
                Section(header: Text("Title")) {
                    TextField("Title", text: $song.title)
                }
                
                Section(header: Text("Artist")) {
                    TextField("Artist", text: $song.artist)
                }
                
                Section(header: Text("Album")) {
                    HStack {
                        // Dans l'idéal avoir un attribut $song.image
                        Image("AFD")
                            .resizable()
                            .frame(width: 100, height: 100)
                            .background(Color(.systemGray6))
                            .mask(RoundedRectangle(cornerRadius: 15))
                        
                        HStack {
                            TextField("Album", text: $song.album)
                                
                        }
                        .frame(
                            maxWidth: .infinity,
                            alignment: .trailing
                        )
                        
                    }
                    
                }
                
                Section(header: Text("Duration")) {
                    HStack {
                        Picker("Minutes", selection: $minutes) {
                            ForEach(0..<60) { Text("\($0) min").tag($0) }
                        }
                        .pickerStyle(.wheel)
                        .frame(maxWidth: .infinity)
                        
                        Text(":").fontWeight(.bold)
                        
                        Picker("Seconds", selection: $seconds) {
                            ForEach(0..<60) { Text("\($0) sec").tag($0) }
                        }
                        .pickerStyle(.wheel)
                        .frame(maxWidth: .infinity)
                        
                        Text("")
                    }
                    .onChange(of: minutes) {_, _ in updateDuration() }
                    .onChange(of: seconds) {_, _ in updateDuration() }
                }
                
            }
            .onAppear {
                minutes = song.duration / 60
                seconds = song.duration % 60
            }
            .navigationTitle(song.title)
            .toolbar {
                ToolbarItem(placement: .principal) { // j'ajoute un .toolbar pour pouvoir modifier la font du navigation title uniquement sinon c'est toute la font du form qui est modifiée
                    Text(song.title)
                        .font(.system(size: 14, weight: .bold))
                        .lineLimit(1)
                }
            }
        }
        
        private func updateDuration() {
            song.duration = minutes * 60 + seconds
        }
}

#Preview {
    SongDetailsView(
        song: .constant(
            Song(
                title: "Dreams",
                artist: "Fleetwood Mac",
                album: "Rumours",
                duration: 257
            ),
        )
    )
}
