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
                        .fill(Color.orange)
                        .frame(width: 140, height: 140)
                        .shadow(color: .orange.opacity(0.5), radius: 20)

                    Image(systemName: "chart.line.uptrend.xyaxis")
                        .font(.system(size: 56, weight: .bold))
                        .foregroundStyle(.black)
                }

                Text("Expense Tracker")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.white)
            }
        }
    }
}

#Preview {
    HomeView()
}
