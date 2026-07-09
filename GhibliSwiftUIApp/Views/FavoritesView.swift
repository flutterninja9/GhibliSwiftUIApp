//
//  FavoritesView.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 27/06/26.
//

import SwiftUI

struct FavoritesView: View {
    let filmsViewModel: FilmsViewModel
    let favoritesVM: FavoritesViewModel
    
    var films: [Film] {
        let favoriteIds = favoritesVM.favoritesIds
        let favoriteFilms = filmsViewModel.films.filter { film in
            favoriteIds.contains(film.id)
        }
        
        return favoriteFilms
    }
    
    var body: some View {
        NavigationStack {
            Group {
                if films.isEmpty {
                    ContentUnavailableView("No favorites yet", systemImage: "heart")
                } else {
                    FilmListView(films: films, favouriteVm: favoritesVM)
                }
            }
            .navigationTitle("Favorites")
        }
    }
}

#Preview {
    FavoritesView(filmsViewModel: FilmsViewModel(service: MockGhibliService()), favoritesVM: FavoritesViewModel())
}
