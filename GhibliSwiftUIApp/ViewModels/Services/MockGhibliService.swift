//
//  MockGhibliService.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 24/06/26.
//

import Foundation

struct MockGhibliService: GhibliService {
    private struct SampleData: Decodable {
        let films: [Film]
        let people: [Person]
    }
    
    private func loadSampleData() throws -> SampleData {
        do {
            guard let url = Bundle.main.url(forResource: "SampleData", withExtension: "json") else {
                throw ApiError.invalidUrl
            }
            
            let data = try Data(contentsOf: url)
            return try JSONDecoder().decode(SampleData.self, from: data)
        } catch let error as DecodingError {
            throw ApiError.decodingFailed(error)
        } catch {
            throw ApiError.networkError(error)
        }
    }
    
    func fetchFilms() async throws -> [Film] {
        let sampleData = try loadSampleData()
        
        return sampleData.films
    }
    
    func searchFilm(for searchTerm: String) async throws -> [Film] {
        let films = try await fetchFilms()
        
        return films.filter { film in
            film.title.lowercased().contains(searchTerm.lowercased())
        }
    }
    
    func fetchPerson(from URLString: String) async throws -> Person {
        let sampleData = try loadSampleData()
        
        return sampleData.people.first!
    }
    
    // MARK: Only for preview
    func fetchFilm() throws -> Film {
        let sampleData = try loadSampleData()
        
        return sampleData.films.first!
    }
}
