//
//  Notification.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 29/03/2026.
//

import Foundation

protocol NotificationRepo {
     func requestPermission()
    func sendNotification(title: String, body: String)
}
