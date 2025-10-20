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
                
                Section(header: Text("Duration")) {
                    HStack {
                        Picker("Minutes", selection: $minutes) {
                            ForEach(0..<60) { Text("\($0)").tag($0) }
                        }
                        .pickerStyle(.wheel)
                        .frame(maxWidth: .infinity)
                        
                        Text("min     :    ")
                        
                        Picker("Seconds", selection: $seconds) {
                            ForEach(0..<60) { Text("\($0)").tag($0) }
                        }
                        .pickerStyle(.wheel)
                        .frame(maxWidth: .infinity)
                        
                        Text(" sec")
                    }
                    .onChange(of: minutes) { _ in updateDuration() }
                    .onChange(of: seconds) { _ in updateDuration() }
                }
            }
            .onAppear {
                minutes = song.duration / 60
                seconds = song.duration % 60
            }
        }
        
        private func updateDuration() {
            song.duration = minutes * 60 + seconds
        }
}

#Preview {
    SongDetailsView(song: .constant(Song(title: "Love Is a long Road", artist: "Tom Petty", duration: 247)))
}
