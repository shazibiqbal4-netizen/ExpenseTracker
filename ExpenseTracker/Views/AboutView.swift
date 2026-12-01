//
//  AboutView.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 30/11/2026.
//

import SwiftUI

struct AboutView: View {
    private var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }

    private var buildNumber: String {
        Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }

    var body: some View {
        ZStack {
            AppBackground()

            ScrollView {
                VStack(spacing: 20) {
                    header
                    aboutCard
                    featuresCard
                    detailsCard
                }
                .padding()
            }
        }
        .navigationTitle("About")
        .navigationBarTitleDisplayMode(.inline)
    }

    // MARK: - Sections

    private var header: some View {
        VStack(spacing: 12) {
            Image("Image")
                .resizable()
                .scaledToFit()
                .frame(width: 110, height: 110)
                .clipShape(RoundedRectangle(cornerRadius: 26, style: .continuous))
                .shadow(color: .blue.opacity(0.35), radius: 16, y: 8)

            Text("Expense Tracker")
                .font(.title)
                .bold()
                .foregroundStyle(.blue)

            Text("Version \(appVersion)")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding(.top, 8)
    }

    private var aboutCard: some View {
        card {
            Text("About the app")
                .font(.headline)

            Text("Expense Tracker helps you record your income and expenses in one place, so you always know where your money goes.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }

    private var featuresCard: some View {
        card {
            Text("Features")
                .font(.headline)

            featureRow(icon: "minus.circle.fill", text: "Add your daily expenses")
            featureRow(icon: "plus.circle.fill", text: "Add your income")
            featureRow(icon: "list.bullet.rectangle.fill", text: "See all your transactions")
            featureRow(icon: "chart.pie.fill", text: "Get an overview on the dashboard")
        }
    }

    private var detailsCard: some View {
        card {
            Text("App info")
                .font(.headline)

            detailRow(title: "App name", value: "Expense Tracker")
            detailRow(title: "Version", value: appVersion)
            detailRow(title: "Build", value: buildNumber)
            detailRow(title: "Developer", value: "Shazib Iqbal")
        }
    }
    
    private func card<Content: View>(@ViewBuilder content: () -> Content) -> some View {
        VStack(alignment: .leading, spacing: 12) {
            content()
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
    }

    private func featureRow(icon: String, text: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundStyle(.blue)
                .frame(width: 28)

            Text(text)
                .font(.subheadline)
        }
    }

    private func detailRow(title: String, value: String) -> some View {
        HStack {
            Text(title)
                .foregroundStyle(.secondary)
            Spacer()
            Text(value)
                .bold()
        }
        .font(.subheadline)
    }
}

#Preview {
    NavigationStack {
        AboutView()
    }
}
