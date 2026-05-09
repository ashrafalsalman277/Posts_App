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
    let service = NotificationService()
    
    func loadPosts() {
        API_Handler.shared.request(endpoint: "/posts") { (result: Result<[Posts], APIErrors>) in
            
            switch result {
            case .success(let fetchedPosts):
                self.posts = fetchedPosts
                
            case .failure(let error):
                print(error.localizedDescription)
            }
           
            
        }
   
    }
    func sendNotificaton(){
        self.service.sendNotification(title: "Done!!", body: "Test Notification")
    }
    
}

