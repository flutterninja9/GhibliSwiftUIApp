//
//  ContentView.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 27/06/26.
//

import SwiftUI

struct ContentView: View {
    @Environment(FilmsViewModel.self) var filmsViewModel: FilmsViewModel
    @Environment(FavoritesViewModel.self) var favoritesViewModel: FavoritesViewModel
    @Environment(SearchViewModel.self) var searchViewModel: SearchViewModel
    
    var body: some View {
        TabView {
            Tab("Movies", systemImage: "movieclapper") {
                MoviesView(filmsVm: filmsViewModel, favoritesVm: favoritesViewModel)
            }
            
            Tab("Favorites", systemImage: "heart") {
                FavoritesView(filmsViewModel: filmsViewModel, favoritesVM: favoritesViewModel)
            }
            
            Tab("Settings", systemImage: "gear") {
                SettingsView()
            }
            
            Tab("Search", systemImage: "magnifyingglass", role: .search) {
                SearchView(
                    searchViewModel: searchViewModel,
                    favoriteViewModel: favoritesViewModel
                )
            }
        }
        .task {
            favoritesViewModel.load()
        }
    }
}

#Preview {
    @State @Previewable var vm = FilmsViewModel()
    @State @Previewable var vm2 = FavoritesViewModel()
    @State @Previewable var vm3 = SearchViewModel()
    
    ContentView()
        .environment(vm)
        .environment(vm2)
        .environment(vm3)
}
