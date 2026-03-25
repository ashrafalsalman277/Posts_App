//
//  ContentView.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 12/03/2026.

import SwiftUI

struct ContentView: View {
    
    @ObservedObject var locManager = LocalizationManager.shared
    
    @StateObject var viewModel = PostsViewModel()
    
    var body: some View {
        NavigationStack{
            List(viewModel.posts){post in
                NavigationLink(destination: DetailView(postId: post.id)){
                    HStack{
                        Text("\(post.id)")
                        Text("\(post.title)")
                    }
                }
            }
            .navigationTitle("Posts")
            .onAppear {
                viewModel.loadPosts()
                print(locManager.language)
            }
            .toolbar{
                ToolbarItem(placement: .navigationBarTrailing) {
                    NavigationLink(destination: FavouriteView()) {
                        Image(systemName: "heart.fill")
                            .frame(width: 20, height: 20, alignment: .center)
                            .foregroundColor(Color.red)
                    }
                }
                ToolbarItem(placement: .navigationBarLeading) {
                    Menu {
                        Button{
                            LocalizationManager.shared.setLanguage("en")
                        }label:{
                            HStack{
                                Text("English")
                                if locManager.language == "en"{
                                    Image(systemName: "checkmark")
                                }
                            }
                        }
                        Button{
                            LocalizationManager.shared.setLanguage("ar")                        }label:{
                                HStack{
                                    Text("Arabic")
                                    if locManager.language == "ar"{
                                        Image(systemName: "checkmark")
                                    }
                                }
                                
                            }
                        
                    } label: {
                        Image(systemName: "globe")
                            .imageScale(.large)
                    }
                }
                
            }
        }
        
    }
}

#Preview {
    ContentView()
}
