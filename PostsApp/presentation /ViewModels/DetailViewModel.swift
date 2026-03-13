//
//  DetailViewModel.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 13/03/2026.
//

import Foundation
import Combine

class DetailViewModel:ObservableObject{

    @Published var posts : [Posts] = []
    let networkManager = NetworkManager()
    
    init(){
        networkManager.$posts.assign(to: &$posts)
    }
    
    func loadDataForOnePost(id:Int){
        networkManager.fetchData(id: id)
    }
    
    
}

