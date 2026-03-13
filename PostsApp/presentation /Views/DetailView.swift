//
//  DetailView.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 12/03/2026.
//

import SwiftUI

struct DetailView: View {
    let postId: Int
    @StateObject var viewModel = DetailViewModel()
    
//    @ObservedObject var networkManager:NetworkManager
    @State var didLoad = false

    var body: some View {
        VStack(spacing: 20) {
            if let post = viewModel.posts.first {
                Text(post.title).font(.title).bold()
                Text(post.body).font(.body)
            } else {
                ProgressView()
            }
        }
        .padding()
        .onAppear {
            viewModel.loadDataForOnePost(id: postId)
            didLoad = true
        }
    }
}

#Preview {
    DetailView(postId: 1)
}
