//
//  Person.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 24/06/26.
//

import Foundation

struct Person: Codable, Identifiable, Equatable {
    let id: String
    let name: String
    let gender: String
    let age: String
    let eyeColor: String
    let hairColor: String
    let films: [String]
    
    
    enum CodingKeys: String, CodingKey {
        case id,
             name,
             gender,
             age,
             films
        
        case eyeColor = "eye_color"
        case hairColor = "hair_color"
        
    }
}


import Playgrounds

#Playground {
    let url = URL(string: "https://ghibliapi.vercel.app/people/598f7048-74ff-41e0-92ef-87dc1ad980a9")!
    let (data, response) = try await URLSession.shared.data(from: url)
    let films = try await JSONDecoder().decode(Person.self, from: data)
}
