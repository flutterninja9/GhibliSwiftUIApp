//
//  UserDefaultsFavoriteStorage.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 27/06/26.
//

import Foundation

struct UserDefaultsFavoriteStorage: FavoriteStorageService {
    private let storageKey = "favoriteMovieIds"
    
    func load() -> Set<String> {
        let array = UserDefaults.standard.stringArray(forKey: storageKey) ?? []
        
        return Set(array)
    }
    
    func save(ids: Set<String>) {
        UserDefaults.standard.set(Array(ids), forKey: storageKey)
    }
    
    
}
