//
//  FavoriteStorageService.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 27/06/26.
//

import Foundation

protocol FavoriteStorageService {
    func load() -> Set<String>
    
    func save(ids: Set<String>)
}
