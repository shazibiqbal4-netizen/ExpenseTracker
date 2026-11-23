//
//  SettingsView.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 18/11/2026.
//

import SwiftUI

struct SettingsView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                AppBackground()

                Text("Settings")
                    .font(.title)
                    .bold()
                    .foregroundStyle(.orange)
            }
        }
    }
}

#Preview {
    SettingsView()
}
