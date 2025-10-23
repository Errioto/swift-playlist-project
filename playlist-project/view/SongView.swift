//
//  SongView.swift
//  playlist-project
//
//  Created by Eliot BERTHOMIER on 19/10/2025.
//

import SwiftUI

struct SongView: View {

    @Binding var song: Song

    //let onTap: () -> Void

    @State private var isPressed = false

    var body: some View {
        HStack {

            Text(song.title)
                .lineLimit(1)
                .truncationMode(.tail)
                .frame(maxWidth: .infinity, alignment: .leading)
                .font(.system(size: 15))

            Text(song.artist)
                .lineLimit(1)
                .truncationMode(.tail)
                .containerRelativeFrame(
                    .horizontal,
                    count: 13,
                    span: 3,
                    spacing: 0,
                    alignment: .leading
                )
                .font(.system(size: 12))

            Text(formatDuration(song.duration))
                .lineLimit(1)
                .truncationMode(.tail)
                .containerRelativeFrame(
                    .horizontal,
                    count: 25,
                    span: 3,
                    spacing: 0,
                    alignment: .trailing
                )
                .font(.system(size: 13).weight(.bold))
                .foregroundStyle(.tint)
        }.padding(.horizontal)
            .padding(.vertical, 8)
            .background(
                RoundedRectangle(cornerRadius: 8)
                    .fill(isPressed ? Color(.systemGray6) : Color(.white))
            )
            //.opacity(isPressed ? 0.8 : 1.0)
            //.scaleEffect(isPressed ? 0.95 : 1.0)
            .animation(.easeInOut(duration: 0.15), value: isPressed)
            .contentShape(Rectangle())
            .onTapGesture {
                withAnimation {
                    isPressed.toggle()
                    song.selected.toggle()
                }
            }

    }
}

#Preview(traits: .sizeThatFitsLayout) {
    VStack(spacing: 3) {
        SongView(
            song: .constant(
                Song(
                    title: "Dreams",
                    artist: "Fleetwood Mac",
                    album: "Rumours",
                    duration: 257
                ),
            )
        )
        
        SongView(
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

}
