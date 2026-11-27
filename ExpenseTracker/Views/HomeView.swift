//
//  HomeView.swift
//  ExpenseTracker
//

import SwiftUI

struct HomeView: View {
    var body: some View {
        ZStack {
            AppBackground()

            VStack(spacing: 20) {
                ZStack {
                    Circle()
                        .fill(Color.blue)
                        .frame(width: 140, height: 140)
                        .shadow(color: .blue.opacity(0.5), radius: 20)

                    Image(systemName: "chart.line.uptrend.xyaxis")
                        .font(.system(size: 56, weight: .bold))
                        .foregroundStyle(.white)
                }

                Text("Expense Tracker")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.blue)
            }
        }
    }
}

#Preview {
    HomeView()
}
