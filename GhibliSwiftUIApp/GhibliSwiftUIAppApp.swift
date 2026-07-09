//
//  GhibliSwiftUIAppApp.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 24/06/26.
//

import SwiftUI

@main
struct GhibliSwiftUIAppApp: App {
    @State private var filmsViewModel = FilmsViewModel()
    @State private var favoritesViewModel = FavoritesViewModel()
    @State private var searchViewModel = SearchViewModel()
    
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                ContentView()
            }
        }
        .environment(filmsViewModel)
        .environment(favoritesViewModel)
        .environment(searchViewModel)
    }
}
