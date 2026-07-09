//
//  Film.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 24/06/26.
//

import Foundation

struct Film: Codable, Identifiable, Equatable, Hashable {
    let id: String
    let title: String
    let image: String
    let banner: String
    let description: String
    let director: String
    let releaseDate: String
    let duration: String
    let people: [String]
    
    
    enum CodingKeys: String, CodingKey {
        case id,
             title,
             image,
             description,
             director,
             people
        
        case banner = "movie_banner"
        case releaseDate = "release_date"
        case duration = "running_time"
        
    }
}


import Playgrounds

#Playground {
    let url = URL(string: "https://ghibliapi.vercel.app/films")!
    let (data, response) = try await URLSession.shared.data(from: url)
    let films = try await JSONDecoder().decode([Film].self, from: data)
}
