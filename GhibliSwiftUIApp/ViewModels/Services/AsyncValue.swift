//
//  LoadingState.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 03/07/26.
//

enum AsyncValue<T: Equatable>: Equatable {
    case initial
    case loading
    case loaded(T)
    case failure(String)
}
