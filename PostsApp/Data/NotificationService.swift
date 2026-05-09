//
//  NotificationService.swift
//  PostsApp
//
//  Created by Ashraf alsalman on 29/03/2026.
//

import Foundation
import UserNotifications
import FirebaseMessaging


class NotificationService:NotificationRepo{
    
    func sendNotification(title: String, body: String) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default
        
//        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 2, repeats: false)
        
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: nil)
        
        UNUserNotificationCenter.current().add(request)
    }
    
    func requestPermission() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .badge, .sound]) { granted, _ in}
    }
}
