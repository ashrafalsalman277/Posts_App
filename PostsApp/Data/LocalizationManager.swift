//
//  LocalizationManager.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 24/03/2026.
//

import Foundation
import UIKit

class LocalizationManager: ObservableObject {
    
    static let shared = LocalizationManager()
    
    @Published var language: String {
        didSet {
            UserDefaults.standard.set(language, forKey: "language")
        }
    }
    
    private init() {
       language = UserDefaults.standard.string(forKey: "language") ?? "en"
    }
    
    func setLanguage(_ lang: String) {
        language = lang
        UIView.appearance().semanticContentAttribute = language == "ar" ? .forceRightToLeft : .forceLeftToRight
    }
}
