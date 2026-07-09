//
//  GhibliService.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 24/06/26.
//

protocol GhibliService: Sendable {
    func fetchFilms() async throws -> [Film]
    
    func fetchPerson(from URLString: String) async throws -> Person
    
    func searchFilm(for searchTerm: String) async throws -> [Film]
}
