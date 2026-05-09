//
//  NetworkManager.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 12/03/2026.
//

import Foundation

class NetworkManager:ObservableObject{
    
    @Published var posts : [Posts] = []
    let notificationService = NotificationService()
    
    let url = "https://jsonplaceholder.typicode.com/posts"
    
    func fetchData(id:Int){
        let completeURL = "\(url)/\(id)"
        PerformRequest(urlString: completeURL,expectedArray: false)
        notificationService.sendNotification(title: "Donee!!", body: "posts updated")
    }
    
    func fetchData(){
        PerformRequest(urlString: url,expectedArray: true)
    }
    
    func PerformRequest(urlString:String,expectedArray:Bool){
        print("Request:", urlString)
        
        if let url = URL(string: urlString){
            let urlSession = URLSession(configuration: .ephemeral)
            let task = urlSession.dataTask(with: url) { data, response, error in
                if error != nil{
                    print(error!.localizedDescription)
                }
                else{
                    let decoder = JSONDecoder()
                    if expectedArray{
                        if let safeData = data{
                            do{
                                print("Data received")
                                let result = try decoder.decode([Posts].self, from: safeData)
                                DispatchQueue.main.async{
                                    self.posts = result
                                }
                            }
                            catch{
                                print(error.localizedDescription)
                            }
                        }
                        
                    }else{
                        if let safeData = data{
                            do{
                                print("Data received")
                                let result = try decoder.decode(Posts.self, from: safeData)
                                DispatchQueue.main.async{
                                    self.posts = [result]
                                }
                                
                            }
                            catch{
                                print(error.localizedDescription)
                            }
                        }
                    }
                }
            }
            task.resume()
        }
    }
}

    
    
