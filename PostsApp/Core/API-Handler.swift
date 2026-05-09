//
//  API-Handler.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 16/03/2026.
//

import Foundation

class API_Handler{
    
    static let shared = API_Handler()
    private init(){}
    
    func request<T:Codable>(endpoint:String,completion:@escaping(Result<T,APIErrors>)->Void){
        
        let baseURL = "https://jsonplaceholder.typicode.com"
        let completeURL = baseURL + endpoint
        
        if let url = URL(string: completeURL){
            
            var request = URLRequest(url: url)
            request.httpMethod = "GET"
            
            let URLSession = URLSession(configuration: .ephemeral)
            
            let task = URLSession.dataTask(with: request) { data, response, error in
                if error != nil{
                    completion(.failure(.connectionError))
                }
                else{
                    if let safeData = data{
                        let decoder = JSONDecoder()
                        do{
                            let result = try decoder.decode(T.self, from: safeData)
                            DispatchQueue.main.async {
                                completion(.success(result))
                            }
                        }
                        catch{
                            completion(.failure(.decodingError))
                        }
                    }
                }
        }
            task.resume()
        }else{
            completion(.failure(.urlError))
        }
}
    
    
}
