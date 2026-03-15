//
//  DetailViewModel.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 13/03/2026.
//

import Foundation
import Combine

class DetailViewModel:ObservableObject{
    
    let userDefault = UserDefaults.standard

    @Published var posts : [Posts] = []
    let networkManager = NetworkManager()
    let favManager = FavoritesManager()
    
    init(){
        networkManager.$posts.assign(to: &$posts)
    }
    
    func loadDataForOnePost(id:Int){
        networkManager.fetchData(id: id)
    }
    
    func toggleFav(postID:Int){
        favManager.toggleFav(postId: postID)
    }
    
    func isFav(postID:Int)->Bool{
        favManager.isFavorite(postID: postID)
    }
    
    
    
}

