//
//  FilmDetailsViewModel.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 25/06/26.
//

import Foundation
import Observation

@Observable
class FilmDetailsViewModel {
    private let service: GhibliService
    var state: AsyncValue<[Person]> = .initial
    
    init(service: GhibliService = DefaultGhibliService()) {
        self.service = service
    }
    
    func fetch(film: Film) async {
        guard state != .loading else { return }
        
        do {
            state = .loading
            var people: [Person] = []
            try await withThrowingTaskGroup(of: Person.self) { group in
                for personUrlString in film.people {
                    group.addTask {
                        try await self.service.fetchPerson(from: personUrlString)
                    }
                }
                
                for try await person in group {
                    people.append(person)
                }
                
                state = .loaded(people)
            }
        }
        catch let error as ApiError {
            print(error.localizedDescription)
            state = .failure(error.getReadableMessage())
        } catch {
            state = .failure("Something went wrong!")
        }
    }
}


import Playgrounds

#Playground {
    let mockService = MockGhibliService()
    let vm = FilmDetailsViewModel(service: mockService)
    let film = try? mockService.fetchFilm()
    
    await vm.fetch(film: film!)
    
    let test = vm.state
}
