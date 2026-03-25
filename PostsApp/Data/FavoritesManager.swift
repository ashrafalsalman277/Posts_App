//
//  FavoritesManager.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 15/03/2026.
//

import Foundation


class FavoritesManager{
    
    private var userDefault = UserDefaults.standard
    private let favKey = "favItemsID"
    
    func getAllFav() -> [Int]{
        return userDefault.array(forKey: favKey) as? [Int] ?? []
    }
    
    func toggleFav(postId:Int){
        var currentFav = getAllFav()
        if let index = currentFav.firstIndex(of: postId){
            currentFav.remove(at: index)
        }else{
            currentFav.append(postId)
        }
        userDefault.set(currentFav, forKey: favKey)
        print(currentFav)

    }
    
     func isFavorite(postID:Int)-> Bool{
        let checkArr = getAllFav()
        return checkArr.contains(postID)
    }
     
    
    
}
