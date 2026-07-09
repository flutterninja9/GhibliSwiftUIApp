//
//  ApiError.swift
//  GhibliSwiftUIApp
//
//  Created by Anirudh on 25/06/26.
//

import Foundation

enum ApiError: LocalizedError {
    case invalidUrl
    case invalidResponse
    case decodingFailed(Error)
    case networkError(Error)
        
    func getReadableMessage() -> String {
        var errorMessage: String = ""
        
        switch(self) {
        case .invalidUrl:
            errorMessage = "Invalid url"
        case .invalidResponse:
            errorMessage = "Invalid response returned from server"
        case let .decodingFailed(e):
            errorMessage = "Decoding response failed: \(e.localizedDescription)"
        case let .networkError(e):
            errorMessage = "Network failure: \(e.localizedDescription)"
        }
        
        return errorMessage
    }
    
}
