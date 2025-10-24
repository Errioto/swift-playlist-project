import SwiftUI

struct SongListView: View {

    @StateObject var songRepository = Injector.songRepository
    
    @State private var navigateToSelectedSongs = false
    @State private var sliderResetToggle = false

    @State private var titleOrder: SortOrder = .none
    @State private var artistOrder: SortOrder = .none
    @State private var durationOrder: SortOrder = .none

    @State var viewState = CGSize(width: 0, height: 50)
    
    var selectedSongs: [Song] {
        songRepository.songs.filter { $0.selected }
    }
    
    private var sortedSongs: [Binding<Song>] {
        
        if titleOrder == .ascending {
            return $songRepository.songs.sorted { $song1, $song2 in
                song1.title < song2.title
                /*
                    .localizedCaseInsensitiveCompare(
                        song2.title
                    ) == .orderedAscending
                 */
            }
        }
        /*
        if titleOrder == .descending {
            return songRepository.songs.sorted {
                $0.title
                    .localizedCaseInsensitiveCompare(
                        $1.title
                    ) == .orderedDescending
            }
        }
        
        if artistOrder == .ascending {
            return songRepository.songs.sorted {
                $0.artist
                    .localizedCaseInsensitiveCompare(
                        $1.artist
                    ) == .orderedAscending
            }
        }
        if artistOrder == .descending {
            return songRepository.songs.sorted {
                $0.artist
                    .localizedCaseInsensitiveCompare(
                        $1.artist
                    ) == .orderedDescending
            }
        }
        
        if durationOrder == .ascending {
            return songRepository.songs.sorted { $0.duration < $1.duration}
        }
        
        if durationOrder == .ascending {
            return songRepository.songs.sorted { $0.duration > $1.duration}
        }
         */
        return $songRepository.songs.map { $song in
            $song
        }
    }
    
//    var selectedSongs: [Binding<Song>] {
//        $songRepository.songs.sorted { $song1, $song2 in
//            if titleOrder == .ascending {
//                return song1.title < song2.title
//            }
//            
//            
//            return song1.id < song2.id
//            
//            
//        }
//    }


    var body: some View {
        Text("Compose your playlist")
            .lineLimit(1)
            .truncationMode(.tail)
            .frame(maxWidth: .infinity, alignment: .center)
            .font(.system(size: 30, weight: .ultraLight))
            .padding(.top, 10)
        VStack {

            HStack {
                sortButton(
                    label: "Title",
                    order: $titleOrder,
                    other1: $artistOrder,
                    other2: $durationOrder,
                    action: { _ in
                        titleOrder.toggle()
                    }
                )
/*
                sortButton(
                    label: "Artist",
                    order: $artistOrder,
                    other1: $titleOrder,
                    other2: $durationOrder,
                    action: { order in
                        sortSongs(by: \.artist, order: order)
                    }
                )

                sortButton(
                    label: "Time",
                    order: $durationOrder,
                    other1: $titleOrder,
                    other2: $artistOrder,
                    action: { order in
                        sortSongsByDuration(order: order)
                    }
                )
 */
            }
            .padding()

            List(sortedSongs) { $song in
                NavigationLink(destination: SongDetailsView(song: $song)) {
                    SongView(song: $song)
                }
                //.listRowSeparator(.hidden)
            }
            .listStyle(PlainListStyle())


            // Swipe to confirm button
            NavigationStack {
                VStack {
                   
                    
                        
                    Spacer()
                    if !selectedSongs.isEmpty {
                        Text("Total duration : " + computeDuration(selectedSongs: selectedSongs))
                    }
                    
                    // Button configuration
                    let config = SlideToConfirm.Config(
                        idlText: "Add \(selectedSongs.count) " + (selectedSongs.count == 1 ? "song" : "songs") + " to playlist",
                        onSwipeText: "Keep Going !",
                        confirmationText: "Sending...",
                        tint: Color(.tintColor),
                        foregroundColor: Color(.systemGray6)
                    )
                    
                    SlideToConfirm(
                        config: config,
                        onSwiped: {
                            navigateToSelectedSongs = true
                            sliderResetToggle.toggle()
                        },
                        isDisabled: selectedSongs.isEmpty,
                        resetTrigger: sliderResetToggle
                    )
                }
            }.navigationDestination(isPresented: $navigateToSelectedSongs) {
                SelectedSongsView(selectedSongs: selectedSongs)
                    .onDisappear {
                        if sliderResetToggle == false {
                            sliderResetToggle = true
                        }
                        print(selectedSongs)
                    }
            }


        }
        .padding()
    }

    // MARK: - Bouton réutilisable
    private func sortButton(
        label: String,
        order: Binding<SortOrder>,
        other1: Binding<SortOrder>,
        other2: Binding<SortOrder>,
        action: @escaping (SortOrder) -> Void  //la closure peut-être appelée plus tard comme un future
    ) -> some View {
        Button {
            // Réinitialise les autres tris
            other1.wrappedValue = .none
            other2.wrappedValue = .none

            // Change l'ordre de tri
            order.wrappedValue.toggle()
            print("test")
            action(order.wrappedValue)
        } label: {
            Label(label, systemImage: systemImageForSort(order.wrappedValue))
                .frame(maxWidth: .infinity)
                .lineLimit(1)
        }
        .buttonStyle(.borderedProminent)
        .tint(tintColor(for: order.wrappedValue))
    }

    // MARK: - Icônes
    private func systemImageForSort(_ order: SortOrder) -> String {
        switch order {
        case .none:
            return "arrow.up.arrow.down"
        case .ascending:
            return "arrow.up"
        case .descending:
            return "arrow.down"
        }
    }

    // MARK: - Couleur dynamique
    private func tintColor(for order: SortOrder) -> Color {
        switch order {
        case .none:
            return .gray.opacity(0.4)  // bouton neutre
        case .ascending, .descending:
            return .blue  // bouton actif
        }
    }

    // MARK: - Tri
//    private func sortSongs(by keyPath: KeyPath<Song, String>, order: SortOrder)
//    {
//        switch order {
//        case .none:
//            songRepository.songs.sort { $0.id < $1.id }
//        case .ascending:
//            songRepository.songs.sort {
//                $0[keyPath: keyPath] < $1[keyPath: keyPath]
//            }
//        case .descending:
//            songRepository.songs.sort {
//                $0[keyPath: keyPath] > $1[keyPath: keyPath]
//            }
//        }
//    }
//
//    private func sortSongsByDuration(order: SortOrder) {
//        switch order {
//        case .none:
//            songRepository.songs.sort { $0.id < $1.id }
//        case .ascending:
//            songRepository.songs.sort { $0.duration < $1.duration }
//        case .descending:
//            songRepository.songs.sort { $0.duration > $1.duration }
//        }
//    }
    
    private func computeDuration(selectedSongs: [Song]) -> String {
        // Calcule le total en secondes
        let totalSeconds = selectedSongs.reduce(0) { $0 + $1.duration }
        
        // Retourne une chaîne formatée : "MM:SS"
        return formatDuration(totalSeconds)
    }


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
