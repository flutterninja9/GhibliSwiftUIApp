//
//  FilmListView.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 24/06/26.
//

import SwiftUI

struct FilmListView: View {
    var films: [Film]
    var favouriteVm: FavoritesViewModel
    
    var body: some View {
        if films.isEmpty {
            Text("No films found")
        }
        
        List(films) { film in
            NavigationLink(value: film) {
                HStack {
                    FilmImageView(imageUrl: film.image)
                        .frame(width: 100, height: 150)
                    
                    VStack(alignment: .leading) {
                        HStack {
                            Text(film.title)
                                .font(.title3)
                                .bold()
                            
                            Spacer()
                            
                            Button(action: {
                                favouriteVm.toggleFavorite(for: film.id)
                            }, label: {
                                Image(systemName: "heart.fill")
                                    .foregroundStyle(
                                        favouriteVm.isFavorite(filmId: film.id)
                                        ? .red
                                        : Color(white: 0.2, opacity: 0.5)
                                    )
                            })
                            .buttonStyle(.borderless)
                        }
                        .padding(.bottom, 8)
                        
                        Text("Directed by \(film.director)")
                            .font(.caption)
                        
                        Text("Released in \(film.releaseDate)")
                            .font(.caption)
                        
                    }
                }
            }
        }
        .navigationDestination(for: Film.self) { film in
            FilmDetailView(film: film)
        }
    }
}

#Preview {
    let service = MockGhibliService()
    let film = try! service.fetchFilm()
    
    NavigationStack {
        FilmListView(films: [film], favouriteVm: FavoritesViewModel())
    }
}
