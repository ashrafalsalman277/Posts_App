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
    @Published var post : Posts?

    let favManager = FavoritesManager()
    

    
    
    
    func loadDataForOnePost(id:Int) {
        API_Handler.shared.request(endpoint: "/posts/\(id)") { (result: Result<Posts, APIErrors>) in
            
            switch result {
            case .success(let fetchedPosts):
                self.post = fetchedPosts
                
            case .failure(let error):
                print(error.localizedDescription)
            }
           
            
        }
   
    }
    
    
    
//    func loadDataForOnePost(id:Int){
//        networkManager.fetchData(id: id)
//    }
    
    func toggleFav(postID:Int){
        favManager.toggleFav(postId: postID)
    }
    
    func isFav(postID:Int)->Bool{
        favManager.isFavorite(postID: postID)
    }
    
    
    
}

