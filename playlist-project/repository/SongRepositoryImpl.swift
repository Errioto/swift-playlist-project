import Combine
//
//  SongRepositoryImpl.swift
//  playlist-project
//
//  Created by Eliot BERTHOMIER on 17/10/2025.
//
import Foundation

class SongRepositoryImpl: SongRepository {

    @Published var songs = [
        Song(
            title: "Piano Concerto No. 2 in C Minor, I. Moderato",
            artist: "Sergei Rachmaninoff",
            album: "Rachmaninoff: Piano Concertos Nos. 2 & 3",
            duration: 600
        ),
        Song(
            title: "Piano Concerto No. 2 in C Minor, II. Adagio sostenuto",
            artist: "Sergei Rachmaninoff",
            album: "Rachmaninoff: Piano Concertos Nos. 2 & 3",
            duration: 655
        ),
        Song(
            title: "Piano Concerto No. 2 in C Minor, III. Allegro scherzando",
            artist: "Sergei Rachmaninoff",
            album: "Rachmaninoff: Piano Concertos Nos. 2 & 3",
            duration: 644
        ),
        Song(
            title: "Requiem: Lacrimosa",
            artist: "Wolfgang Amadeus Mozart",
            album: "Mozart: Requiem",
            duration: 186
        ),
        Song(
            title: "Clair de Lune",
            artist: "Claude Debussy",
            album: "Suite Bergamasque",
            duration: 300
        ),
        Song(
            title: "Symphony No. 5 in C Minor, I. Allegro con brio",
            artist: "Ludwig van Beethoven",
            album: "Beethoven: Symphony No. 5",
            duration: 435
        ),
        Song(
            title: "Nocturne in E-flat Major, Op. 9 No. 2",
            artist: "Frédéric Chopin",
            album: "Chopin: Nocturnes",
            duration: 257
        ),
        Song(
            title: "The Four Seasons: Spring",
            artist: "Antonio Vivaldi",
            album: "The Four Seasons",
            duration: 206
        ),
        Song(
            title: "Gymnopédie No. 1",
            artist: "Erik Satie",
            album: "Satie: Gymnopédies & Gnossiennes",
            duration: 187
        ),
        Song(
            title: "Canon in D Major",
            artist: "Johann Pachelbel",
            album: "Baroque Masterpieces",
            duration: 357
        ),
        Song(
            title: "Rhapsody in Blue",
            artist: "George Gershwin",
            album: "Gershwin: Rhapsody in Blue",
            duration: 1020
        ),

        Song(
            title: "Hotel California",
            artist: "Eagles",
            album: "Hotel California",
            duration: 391
        ),
        Song(
            title: "Come Together",
            artist: "The Beatles",
            album: "Abbey Road",
            duration: 259
        ),
        Song(
            title: "Good Times Roll",
            artist: "The Cars",
            album: "The Cars",
            duration: 226
        ),
        Song(
            title: "Dreams",
            artist: "Fleetwood Mac",
            album: "Rumours",
            duration: 257
        ),
        Song(
            title: "Heroes",
            artist: "David Bowie",
            album: "'Heroes'",
            duration: 366
        ),
        Song(
            title: "No Surprises",
            artist: "Radiohead",
            album: "OK Computer",
            duration: 229
        ),
        Song(
            title: "Creep",
            artist: "Radiohead",
            album: "Pablo Honey",
            duration: 236
        ),
        Song(
            title: "Wish You Were Here",
            artist: "Pink Floyd",
            album: "Wish You Were Here",
            duration: 334
        ),
        Song(
            title: "Time",
            artist: "Pink Floyd",
            album: "The Dark Side of the Moon",
            duration: 414
        ),
        Song(
            title: "Shine On You Crazy Diamond (Parts I-V)",
            artist: "Pink Floyd",
            album: "Wish You Were Here",
            duration: 810
        ),
        Song(
            title: "Every Breath You Take",
            artist: "The Police",
            album: "Synchronicity",
            duration: 254
        ),
        Song(
            title: "Viva La Vida",
            artist: "Coldplay",
            album: "Viva La Vida or Death and All His Friends",
            duration: 242
        ),
        Song(
            title: "Clocks",
            artist: "Coldplay",
            album: "A Rush of Blood to the Head",
            duration: 307
        ),
        Song(
            title: "Layla",
            artist: "Derek and the Dominos",
            album: "Layla and Other Assorted Love Songs",
            duration: 425
        ),
        Song(
            title: "All Along the Watchtower",
            artist: "Jimi Hendrix",
            album: "Electric Ladyland",
            duration: 241
        ),
        Song(
            title: "Riders on the Storm",
            artist: "The Doors",
            album: "L.A. Woman",
            duration: 432
        ),
        Song(
            title: "The Sound of Silence",
            artist: "Simon & Garfunkel",
            album: "Sounds of Silence",
            duration: 188
        ),
        Song(
            title: "Imagine",
            artist: "John Lennon",
            album: "Imagine",
            duration: 187
        ),

        Song(
            title: "Rocket Queen",
            artist: "Guns N' Roses",
            album: "Appetite for Destruction",
            duration: 373
        ),
        Song(
            title: "Sweet Child O’ Mine",
            artist: "Guns N' Roses",
            album: "Appetite for Destruction",
            duration: 356
        ),
        Song(
            title: "Welcome to the Jungle",
            artist: "Guns N' Roses",
            album: "Appetite for Destruction",
            duration: 275
        ),
        Song(
            title: "Back in Black",
            artist: "AC/DC",
            album: "Back in Black",
            duration: 255
        ),
        Song(
            title: "Highway to Hell",
            artist: "AC/DC",
            album: "Highway to Hell",
            duration: 208
        ),
        Song(
            title: "Whole Lotta Love",
            artist: "Led Zeppelin",
            album: "Led Zeppelin II",
            duration: 333
        ),
        Song(
            title: "Black Dog",
            artist: "Led Zeppelin",
            album: "Led Zeppelin IV",
            duration: 296
        ),
        Song(
            title: "Stairway to Heaven",
            artist: "Led Zeppelin",
            album: "Led Zeppelin IV",
            duration: 482
        ),
        Song(
            title: "Kashmir",
            artist: "Led Zeppelin",
            album: "Physical Graffiti",
            duration: 517
        ),
        Song(
            title: "Enter Sandman",
            artist: "Metallica",
            album: "Metallica (The Black Album)",
            duration: 331
        ),
        Song(
            title: "Master of Puppets",
            artist: "Metallica",
            album: "Master of Puppets",
            duration: 515
        ),
        Song(
            title: "Paranoid",
            artist: "Black Sabbath",
            album: "Paranoid",
            duration: 171
        ),
        Song(
            title: "Smoke on the Water",
            artist: "Deep Purple",
            album: "Machine Head",
            duration: 340
        ),
        Song(
            title: "Don’t Stop Me Now",
            artist: "Queen",
            album: "Jazz",
            duration: 210
        ),
        Song(
            title: "Bohemian Rhapsody",
            artist: "Queen",
            album: "A Night at the Opera",
            duration: 354
        ),
        Song(
            title: "Under Pressure",
            artist: "Queen & David Bowie",
            album: "Hot Space",
            duration: 248
        ),

        Song(
            title: "Strobe",
            artist: "deadmau5",
            album: "For Lack of a Better Name",
            duration: 631
        ),
        Song(
            title: "Adagio for Strings (Tiesto Remix)",
            artist: "Tiesto",
            album: "Just Be",
            duration: 433
        ),
        Song(title: "Opus", artist: "Eric Prydz", album: "Opus", duration: 574),
        Song(
            title: "One More Time",
            artist: "Daft Punk",
            album: "Discovery",
            duration: 321
        ),
        Song(
            title: "Aerodynamic",
            artist: "Daft Punk",
            album: "Discovery",
            duration: 218
        ),
        Song(
            title: "Midnight City",
            artist: "M83",
            album: "Hurry Up, We're Dreaming",
            duration: 251
        ),
        Song(
            title: "Harder, Better, Faster, Stronger",
            artist: "Daft Punk",
            album: "Discovery",
            duration: 224
        ),
        Song(
            title: "Insomnia",
            artist: "Faithless",
            album: "Reverence",
            duration: 519
        ),
        Song(
            title: "Children",
            artist: "Robert Miles",
            album: "Dreamland",
            duration: 426
        ),
        Song(
            title: "Windowlicker",
            artist: "Aphex Twin",
            album: "Windowlicker EP",
            duration: 362
        ),
        Song(
            title: "Right Here, Right Now",
            artist: "Fatboy Slim",
            album: "You've Come a Long Way, Baby",
            duration: 336
        ),
        Song(
            title: "Sandstorm",
            artist: "Darude",
            album: "Before the Storm",
            duration: 231
        ),
        Song(
            title: "Blue Monday",
            artist: "New Order",
            album: "Power, Corruption & Lies",
            duration: 444
        ),
        Song(
            title: "Born Slippy .NUXX",
            artist: "Underworld",
            album: "Trainspotting OST",
            duration: 488
        ),
        Song(
            title: "Café Del Mar (Three N One Remix)",
            artist: "Energy 52",
            album: "Café Del Mar",
            duration: 512
        ),

        Song(
            title: "Take Five",
            artist: "Dave Brubeck Quartet",
            album: "Time Out",
            duration: 324
        ),
        Song(
            title: "So What",
            artist: "Miles Davis",
            album: "Kind of Blue",
            duration: 545
        ),
        Song(
            title: "My Favorite Things",
            artist: "John Coltrane",
            album: "My Favorite Things",
            duration: 799
        ),
        Song(
            title: "Blue in Green",
            artist: "Miles Davis",
            album: "Kind of Blue",
            duration: 331
        ),
        Song(
            title: "Moanin’",
            artist: "Art Blakey & The Jazz Messengers",
            album: "Moanin’",
            duration: 574
        ),
        Song(
            title: "Sing, Sing, Sing",
            artist: "Benny Goodman",
            album: "The Famous 1938 Carnegie Hall Jazz Concert",
            duration: 510
        ),
        Song(
            title: "All Blues",
            artist: "Miles Davis",
            album: "Kind of Blue",
            duration: 693
        ),
        Song(
            title: "Autumn Leaves",
            artist: "Cannonball Adderley",
            album: "Somethin’ Else",
            duration: 662
        ),
        Song(
            title: "In a Sentimental Mood",
            artist: "Duke Ellington & John Coltrane",
            album: "Duke Ellington & John Coltrane",
            duration: 258
        ),
        Song(
            title: "Freddie Freeloader",
            artist: "Miles Davis",
            album: "Kind of Blue",
            duration: 589
        ),
    ]
}
