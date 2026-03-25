//
//  PostsAppApp.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 12/03/2026.
//

import SwiftUI

@main
struct PostsAppApp: App {
    @StateObject var locManager = LocalizationManager.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.locale, .init(identifier: locManager.language))
                .environment(\.layoutDirection, locManager.language == "ar" ? .rightToLeft : .leftToRight)
                .id(locManager.language)
        }
       
    }
}
