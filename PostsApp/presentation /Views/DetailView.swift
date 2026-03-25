//
//  DetailView.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 12/03/2026.
//

import SwiftUI

struct DetailView: View {
    
    //    @ObservedObject var networkManager:NetworkManager
    
    let postId: Int
    @StateObject var viewModel = DetailViewModel()

    @State var isFavorite = false
    
    
    var body: some View {
        VStack(spacing: 20) {
            if let post = viewModel.post {
                Text(post.title).font(.title).bold()
                Text(post.body).font(.body)
                
                Spacer()
                
               
                Button {
                    viewModel.toggleFav(postID: post.id)
                    isFavorite.toggle()
                } label: {
                    HStack{
                        Text(isFavorite ? "Saved to Favorites" : "Add to Favorites")
                        Image(systemName: isFavorite ? "heart.fill":"heart")
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.all)
                    .background(isFavorite ? Color.red:Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(20)
                    .shadow(radius: 5)
                }
                
                
                
            } else {
                ProgressView()
            }
            
            
        }
        .padding()
        .onAppear {
            viewModel.loadDataForOnePost(id: postId)
            isFavorite = viewModel.isFav(postID: postId)
        }
    }
    
}

#Preview {
    DetailView(postId: 1)
}
