//
//  PostsViewModel.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 13/03/2026.
//

import Foundation
import Combine

class PostsViewModel:ObservableObject{
    
    @Published var posts : [Posts] = []
    let networkManager = NetworkManager()
    
    init(){
        networkManager.$posts.assign(to: &$posts)
    }
    
    func loadPosts(){
        DispatchQueue.main.asyncAfter(deadline: .now()+1.0){
            self.networkManager.fetchData()
        }
       
    }
    
    
}
