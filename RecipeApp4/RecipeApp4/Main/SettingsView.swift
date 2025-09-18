//
//  SettingsView.swift
//  RecipeApp4
//
//  Created by Senuri on 2025-08-21.
//

import SwiftUI
import UserNotifications

struct SettingsView: View {
    @AppStorage("isDarkMode") private var isDarkMode = false
    @AppStorage("savedEmail") private var savedEmail = ""

    // Password fields
    @State private var oldPassword: String = ""
    @State private var newPassword: String = ""
    @State private var confirmPassword: String = ""
    @State private var passwordMessage: String?

    @State private var notificationsEnabled: Bool = false
    @State private var notificationStatus: String?

    var body: some View {
        NavigationView {
            Form {
                // MARK: - User Info
                Section {
                    HStack(spacing: 15) {
                        Image(systemName: "person.crop.circle.fill")
                            .resizable()
                            .frame(width: 44, height: 44)
                            .foregroundColor(.accentColor)

                        VStack(alignment: .leading, spacing: 2) {
                            Text(savedEmail.isEmpty ? "Guest User" : savedEmail)
                                .font(.headline)
                            Text("Logged In")
                                .font(.caption)
                                .foregroundColor(.secondary)
                        }
                    }
                    .padding(.vertical, 4)
                }

                // MARK: - Appearance
                Section(header: Text("Appearance")) {
                    Toggle(isOn: $isDarkMode.animation()) {
                        Label("Dark Mode", systemImage: "moon.fill")
                    }
                }

                // MARK: - Password Section
                Section(header: Text("Change Password")) {
                    VStack(spacing: 12) {
                        SecureField("Old Password", text: $oldPassword)
                            .textContentType(.password)

                        SecureField("New Password", text: $newPassword)
                            .textContentType(.newPassword)

                        SecureField("Confirm New Password", text: $confirmPassword)
                            .textContentType(.newPassword)

                        Button(action: updatePassword) {
                            HStack {
                                Spacer()
                                Label("Update Password", systemImage: "key.fill")
                                    .padding(.vertical, 8)
                                Spacer()
                            }
                            .foregroundColor(.white)
                            .background(Color.accentColor)
                            .cornerRadius(8)
                        }
                        .disabled(fieldsAreEmpty)
                        .buttonStyle(PlainButtonStyle())

                        if let message = passwordMessage {
                            Text(message)
                                .font(.footnote)
                                .foregroundColor(message.contains("success") ? .green : .red)
                                .transition(.opacity)
                        }
                    }
                    .padding(.vertical, 6)
                }

                // MARK: - Notifications
                Section(header: Text("Notifications")) {
                    Toggle(isOn: $notificationsEnabled) {
                        Label("Push Notifications", systemImage: "bell.badge.fill")
                    }
                    .onChange(of: notificationsEnabled) { enabled in
                        if enabled {
                            requestNotificationPermission()
                        } else {
                            notificationStatus = "Notifications turned off"
                        }
                    }

                    if let status = notificationStatus {
                        Text(status)
                            .font(.footnote)
                            .foregroundColor(.secondary)
                            .transition(.opacity)
                    }
                }

                // MARK: - About
                Section(header: Text("About")) {
                    HStack {
                        Label("App Version", systemImage: "info.circle")
                        Spacer()
                        Text("1.3.2")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
            .animation(.easeInOut, value: passwordMessage)
        }
        .preferredColorScheme(isDarkMode ? .dark : .light)
        .navigationViewStyle(StackNavigationViewStyle())
    }

    // MARK: - Password Logic
    private func updatePassword() {
        guard !oldPassword.isEmpty else {
            passwordMessage = "Please enter your old password"
            return
        }

        // Here you should verify the old password against stored value (e.g. Keychain or auth backend)
        let dummyStoredPassword = "123456" // Simulated stored password

        guard oldPassword == dummyStoredPassword else {
            passwordMessage = "Old password is incorrect"
            return
        }

        guard newPassword == confirmPassword else {
            passwordMessage = "Passwords do not match"
            return
        }

        guard newPassword.count >= 6 else {
            passwordMessage = "Password must be at least 6 characters"
            return
        }

        // Simulate saving the new password (normally you'd call an API or update Keychain)
        passwordMessage = "Password updated successfully"

        // Clear inputs
        oldPassword = ""
        newPassword = ""
        confirmPassword = ""
    }

    private var fieldsAreEmpty: Bool {
        oldPassword.isEmpty || newPassword.isEmpty || confirmPassword.isEmpty
    }

    // MARK: - Notification Permission
    private func requestNotificationPermission() {
        UNUserNotificationCenter.current()
            .requestAuthorization(options: [.alert, .badge, .sound]) { granted, error in
                DispatchQueue.main.async {
                    if granted {
                        notificationStatus = "Notifications enabled"
                        scheduleTestNotification()
                    } else {
                        notificationStatus = "Permission denied"
                        notificationsEnabled = false
                    }
                }
            }
    }

    private func scheduleTestNotification() {
        let content = UNMutableNotificationContent()
        content.title = "Recipe Reminder"
        content.body = "Don't forget to try a new recipe today!"
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: 5, repeats: false)
        let request = UNNotificationRequest(identifier: UUID().uuidString, content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request)
    }
}

#Preview {
    SettingsView()
}
