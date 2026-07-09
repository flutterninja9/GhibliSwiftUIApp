//
//  FilmImageView.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 26/06/26.
//

import SwiftUI

struct FilmImageView: View {
    let imageUrl: String
    
    var body: some View {
        AsyncImage(url: URL(string: imageUrl)) { phase in
            switch phase {
            case .success(let image):
                    image
                    .resizable()
                    .scaledToFit()
                
            case .failure(let error):
                Text(error.localizedDescription)
                    .foregroundStyle(.red)
                
            default:
                Color(white: 0.5, opacity: 0.5)
                    .overlay {
                        ProgressView()
                            .controlSize(.large)
                    }

            }
        }    }
}

#Preview("film_poster") {
    FilmImageView(imageUrl: "https://image.tmdb.org/t/p/w600_and_h900_bestv2/npOnzAbLh6VOIu3naU5QaEcTepo.jpg")
        .frame(height: 150)
}

#Preview("film_banner") {
    FilmImageView(imageUrl: "https://image.tmdb.org/t/p/w533_and_h300_bestv2/3cyjYtLWCBE1uvWINHFsFnE8LUK.jpg")
        .frame(height: 200)
}
