//
//  HomeView.swift
//  ExpenseTracker
//

//
//  HomeView.swift
//  ExpenseTracker
//

import SwiftUI

struct HomeView: View {
    @State private var appear = false

    var body: some View {
        ZStack {
            AppBackground()

            VStack(spacing: 20) {
                Image("Image")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 100, height: 100)
                    .clipShape(RoundedRectangle(cornerRadius: 32, style: .continuous))
                    .shadow(color: .blue.opacity(0.4), radius: 20, y: 10)
                    .scaleEffect(appear ? 1 : 0.8)
                    .opacity(appear ? 1 : 0)

                Text("Expense Tracker")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.blue)

                Text("Track your spending easily")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                appear = true
            }
        }
    }
}

#Preview {
    HomeView()
}
