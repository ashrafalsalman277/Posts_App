//
//  FavouriteView.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 15/03/2026.
//

import SwiftUI

struct FavouriteView: View {
    
    @State var favPosts : [Int] = []
    
    var body: some View {
        List(favPosts, id: \.self) { id in
            NavigationLink("Post Number : \(id)", destination: DetailView(postId: id))
        }
        .onAppear {
            favPosts = FavoritesManager().getAllFav()
        }
    }
        
}

#Preview {
    FavouriteView()
}
