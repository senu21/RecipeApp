//
//  NotificationManager.swift
//  RecipeApp4
//
//  Created by Senuri on 2025-08-21.
//

import UserNotifications
import SwiftUI

class NotificationManager {
    static let instance = NotificationManager() // Singleton
    
    func requestPermission() {
        UNUserNotificationCenter.current()
            .requestAuthorization(options: [.alert, .sound, .badge]) { success, error in
                if let error = error {
                    print("ERROR: \(error)")
                } else {
                    print("Permission granted: \(success)")
                }
            }
    }
    
    func scheduleNotification(title: String, body: String, seconds: Double) {
        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default

        // trigger after delay
        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: seconds, repeats: false)
        
        let request = UNNotificationRequest(
            identifier: UUID().uuidString,
            content: content,
            trigger: trigger
        )
        
        UNUserNotificationCenter.current().add(request)
    }
}

