//
//  FilmDetailView.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 25/06/26.
//

import SwiftUI

struct FilmDetailView: View {
    @State var vm: FilmDetailsViewModel = FilmDetailsViewModel()
    var film: Film
    
    init(film: Film) {
        self.film = film
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading) {
                FilmImageView(imageUrl: film.banner)
                .frame(height: 240)
                .padding(.bottom)
                
                Text(film.title)
                    .font(.headline)
                    .padding(.bottom)
                
                
                Text(film.description)
                    .font(.subheadline)
                
                Divider()
                
                Group {
                    switch vm.state {
                    case let .loaded(people):
                        VStack(alignment: .leading) {
                            Text("Characters")
                                .font(.title3)
                                .bold()
                            ForEach(people) { person in
                                HStack {
                                    Text(person.name)
                                        .font(.subheadline)
                                    
                                    Spacer()
                                    
                                    HStack {
                                        HStack {
                                            Image(systemName: "eye")
                                                .resizable()
                                                .frame(width: 16)
                                                .frame(height: 8)
                                                .padding(.trailing, 4)
                                            
                                            Text(person.eyeColor)
                                                .font(.caption)
                                        }
                                        
                                        Divider()
                                        
                                        HStack {
                                            Text("Hair")
                                                .font(.caption)
                                            
                                            Text(person.eyeColor)
                                                .font(.caption)
                                        }
                                    }
                                    
                                }
                            }
                        }
                    case let .failure(message):
                        Text(message)
                    default:
                        ProgressView {
                            Text("Loading")
                        }
                    }
                }
            }
            .padding()
            .task(id: film) {
                await vm.fetch(film: film)
            }
        }
        .navigationTitle("Details")
    }
}

#Preview {
    NavigationStack {
        FilmDetailView(film: FilmsViewModel.getFilm())
    }
}
