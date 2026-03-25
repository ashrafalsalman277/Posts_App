//
//  APIErrors.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 16/03/2026.
//

import Foundation

enum APIErrors:Error{
    case urlError
    case serverError
    case decodingError
    case connectionError
}
