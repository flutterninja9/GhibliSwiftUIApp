//
//  DefaultGhibliService.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 24/06/26.
//

import Foundation

struct DefaultGhibliService: GhibliService {
    func fetchPerson(from URLString: String) async throws -> Person {
        return try await fetch(from: URLString)
    }
    
    func fetchFilms() async throws -> [Film] {
        return try await fetch(from: "https://ghibliapi.vercel.app/films")
    }
    
    func searchFilm(for searchTerm: String) async throws -> [Film] {
        let films = try await fetchFilms()
        
        return films.filter { film in
            film.title.lowercased().contains(searchTerm.lowercased())
        }
    }
    
    private func fetch<T: Decodable>(from URLString: String) async throws -> T {
        do {
            guard let url = URL(string: URLString) else {
                throw ApiError.invalidUrl
            }
            
            let (data, response) = try await URLSession.shared.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                throw ApiError.invalidResponse
            }
            
            return try JSONDecoder().decode(T.self, from: data)
        } catch let error as DecodingError {
            throw ApiError.decodingFailed(error)
        } catch let error as URLError {
            throw ApiError.networkError(error)
        }
    }
}
