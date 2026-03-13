//
//  PostData.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 12/03/2026.
//

import Foundation

struct Posts:Identifiable,Codable{//Domain layer
    var id : Int
    var userId : Int
    var title : String
    var body : String
}
