//
//  SearchViewModel.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 03/07/26.
//

import Foundation
import Observation

@Observable
class SearchViewModel {
    var state: AsyncValue<[Film]> = .initial
    let service: GhibliService
    
    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }
    
    func searchFilm(for searchTerm: String) async {
        guard !searchTerm.isEmpty else { return }
        
        try? await Task.sleep(for: .milliseconds(300))
        
        do {
            state = .loading
            let fetchedFilms = try await service.searchFilm(for: searchTerm)
            
            state = .loaded(fetchedFilms)
        } catch let error as ApiError {
            state = .failure(error.getReadableMessage())
        } catch {
            state = .failure("Something went wrong!")
        }
    }
}
