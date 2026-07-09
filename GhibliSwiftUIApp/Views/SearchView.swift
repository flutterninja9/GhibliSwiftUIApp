//
//  SearchView.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 27/06/26.
//

import SwiftUI

struct SearchView: View {
    let searchViewModel: SearchViewModel
    let favoriteViewModel: FavoritesViewModel
    @State private var text: String = ""
    
    init(searchViewModel: SearchViewModel, favoriteViewModel: FavoritesViewModel) {
        self.searchViewModel = searchViewModel
        self.favoriteViewModel = favoriteViewModel
    }
    
    var body: some View {
        NavigationStack {
            Group {
                switch(searchViewModel.state) {
                case .loading:
                    ProgressView()
                case let .loaded(films):
                    FilmListView(films: films, favouriteVm: favoriteViewModel)
                default:
                    Text("Search something")
                }
            }
                .searchable(text: $text)
                .navigationTitle("Search")
                .task(id: text) {
                    await searchViewModel.searchFilm(for: text)
                }
        }
    }
}

#Preview {
    SearchView(
        searchViewModel: SearchViewModel(service: MockGhibliService()),
        favoriteViewModel: FavoritesViewModel()
    )
}
