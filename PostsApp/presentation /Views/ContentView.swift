//
//  ContentView.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 12/03/2026.
//

import SwiftUI

struct ContentView: View {
//    @StateObject var networkManager = NetworkManager()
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
            .onAppear(){
                viewModel.loadPosts()
            }
        }
    }
        
}

#Preview {
    ContentView()
}
