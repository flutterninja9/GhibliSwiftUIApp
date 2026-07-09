//
//  FilmsViewModel.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 24/06/26.
//

import Foundation
import Observation

@Observable
class FilmsViewModel {
    private let service: GhibliService
    var state: AsyncValue<[Film]> = .initial
    var films: [Film] = []
    
    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }
    
    func fetch() async {
        guard state != .loading else { return }
        
        do {
            state = .loading
            films.removeAll()
            let fetchedFilms = try await service.fetchFilms()
            
            films = fetchedFilms
            state = .loaded(films)
        } catch let error as ApiError {
            state = .failure(error.getReadableMessage())
        } catch {
            state = .failure("Something went wrong!")
        }
    }
    
    // MARK: Only for test
    static func getFilm() -> Film {
        return try! MockGhibliService().fetchFilm()
    }
    
}
