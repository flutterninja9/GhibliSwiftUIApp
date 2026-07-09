//
//  FavoritesViewModel.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 27/06/26.
//

import Foundation
import Observation

@Observable
class FavoritesViewModel {
    let storageService: FavoriteStorageService
    var favoritesIds: Set<String> = []
    
    init(storageService: FavoriteStorageService = UserDefaultsFavoriteStorage()) {
        self.storageService = storageService
    }
    
    func load() {
        favoritesIds = storageService.load()
    }
    
    func save() {
        storageService.save(ids: favoritesIds)
    }
    
    func toggleFavorite(for filmId: String) {
        if favoritesIds.contains(filmId) {
            favoritesIds.remove(filmId)
        } else {
            favoritesIds.insert(filmId)
        }
        
        save()
    }
    
    func isFavorite(filmId: String) -> Bool {
        return favoritesIds.contains(filmId)
    }
}
