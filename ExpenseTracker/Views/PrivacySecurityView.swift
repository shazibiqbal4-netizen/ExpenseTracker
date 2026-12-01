//
//  PrivacySecurityView.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 30/11/2026.
//

import SwiftUI

struct PrivacySecurityView: View {
    @Environment(\.openURL) private var openURL

    var body: some View {
        ZStack {
            AppBackground()

            ScrollView {
                VStack(spacing: 20) {
                    infoCard(
                        icon: "lock.shield.fill",
                        title: "Your data",
                        text: "The income and expenses you add are used only to show your transactions and dashboard inside this app."
                    )

                    infoCard(
                        icon: "bell.badge.fill",
                        title: "Permissions",
                        text: "Expense Tracker only asks for permissions it needs, such as notifications. You can change them anytime in iPhone Settings."
                    )

                    infoCard(
                        icon: "faceid",
                        title: "Keep it safe",
                        text: "Use a passcode or Face ID on your iPhone so that other people cannot open your financial information."
                    )

                    settingsButton
                }
                .padding()
            }
        }
        .navigationTitle("Privacy & Security")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Views

    private func infoCard(icon: String, title: String, text: String) -> some View {
        HStack(alignment: .top, spacing: 20) {
            Image(systemName: icon)
                .font(.system(size: 40))
                .foregroundStyle(.blue)
                .frame(width: 50)

            VStack(alignment: .leading, spacing: 8) {
                Text(title)
                    .font(.headline)
                    .bold()
                    .foregroundStyle(.black)

                Text(text)
                    .font(.subheadline)
                    .foregroundStyle(.black)
            }

            Spacer()
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.gray.opacity(0.20))
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }

    private var settingsButton: some View {
        Button {
            if let url = URL(string: UIApplication.openSettingsURLString) {
                openURL(url)
            }
        } label: {
            Text("Open iPhone Settings")
                .font(.headline)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity, minHeight: 50)
                .background(Color.blue)
                .clipShape(RoundedRectangle(cornerRadius: 15))
        }
    }
}

#Preview {
    NavigationStack {
        PrivacySecurityView()
    }
}
