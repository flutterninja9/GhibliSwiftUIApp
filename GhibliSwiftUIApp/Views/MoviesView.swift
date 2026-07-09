//
//  MoviesView.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 27/06/26.
//

import SwiftUI

struct MoviesView: View {
    var filmsVm: FilmsViewModel
    var favoritesVm: FavoritesViewModel
    
    var body: some View {
        NavigationStack {
            Group {
                switch filmsVm.state {
                case let .loaded(films):
                    FilmListView(films: films, favouriteVm: favoritesVm)
                case let .failure(message):
                    Text(message)
                default:
                    ProgressView {
                        Text("Loading")
                    }
                }
            }
            .navigationTitle("Ghibli Films")
        }
        .task {
            await filmsVm.fetch()
        }
    }
}
