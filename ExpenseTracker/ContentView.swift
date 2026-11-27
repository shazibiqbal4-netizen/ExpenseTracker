//
//  ContentView.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 14/11/2026.
//

//import SwiftUI
//
//struct ContentView: View {
//
//    @StateObject private var viewModel = TransactionViewModel()
//    @State private var selectedTab = 0
//    @State private var showSplash = true
//
//    var body: some View {
//        ZStack {
//            TabView(selection: $selectedTab) {
//                DashboardView(viewModel: viewModel) {
//                    selectedTab = 1
//                }
//                .tabItem {
//                    Label("Dashboard", systemImage: "chart.bar.fill")
//                }
//                .tag(0)
//
//                TransactionsView(viewModel: viewModel)
//                    .tabItem {
//                        Label("Transactions", systemImage: "arrow.left.arrow.right")
//                    }
//                    .tag(1)
//
//                SettingsView()
//                    .tabItem {
//                        Label("Settings", systemImage: "gearshape.fill")
//                    }
//                    .tag(2)
//            }
//            .tint(.black)
//            .preferredColorScheme(.light)
//            .opacity(showSplash ? 0 : 1)
//
//            if showSplash {
//                HomeView()
//                    .transition(.opacity)
//            }
//        }
//        .preferredColorScheme(.light)
//        .onAppear {
//            let appearance = UITabBarAppearance()
//            appearance.configureWithOpaqueBackground()
//            appearance.backgroundColor = UIColor(
//                red: 0.93,
//                green: 0.95,
//                blue: 0.98,
//                alpha: 1.0
//            )
//            UITabBar.appearance().standardAppearance = appearance
//            UITabBar.appearance().scrollEdgeAppearance = appearance
//        }
//        .task {
//            try? await Task.sleep(for: .seconds(3))
//            withAnimation(.easeInOut(duration: 0.45)) {
//                showSplash = false
//            }
//        }
//    }
//}
//
//#Preview {
//    ContentView()
//}


import SwiftUI

struct ContentView: View {

    @StateObject private var viewModel = TransactionViewModel()
    @State private var selectedTab = 0
    @State private var showSplash = true

    var body: some View {

        ZStack {

            TabView(selection: $selectedTab) {

                DashboardView(viewModel: viewModel) {
                    selectedTab = 1
                }
                .tabItem {
                    Label("Dashboard", systemImage: "chart.bar.fill")
                }
                .tag(0)

                TransactionsView(viewModel: viewModel)
                    .tabItem {
                        Label("Transactions", systemImage: "arrow.left.arrow.right")
                    }
                    .tag(1)

                SettingsView()
                    .tabItem {
                        Label("Settings", systemImage: "gearshape.fill")
                    }
                    .tag(2)
            }
            .tint(.black)
            .preferredColorScheme(.light)
//            .background {
//                LinearGradient(
//                    colors: [
//                        Color(red: 0.95, green: 0.96, blue: 0.98),
//                        Color(red: 0.91, green: 0.94, blue: 0.98)
//                    ],
//                    startPoint: .top,
//                    endPoint: .bottom
//                )
//                .ignoresSafeArea()
//            }
            .opacity(showSplash ? 0 : 1)

            if showSplash {

                HomeView()
                    .transition(.opacity)
            }
        }
        .preferredColorScheme(.light)
        .onAppear {

            let appearance = UITabBarAppearance()
            appearance.configureWithTransparentBackground()
//            appearance.configureWithOpaqueBackground()
            appearance.backgroundColor = UIColor(
                red: 0.95,
                green: 0.96,
                blue: 0.98,
                alpha: 1.0
            )


            UITabBar.appearance().standardAppearance = appearance
            UITabBar.appearance().scrollEdgeAppearance = appearance
        }
        .task {

            try? await Task.sleep(for: .seconds(3))

            withAnimation(.easeInOut(duration: 0.45)) {
                showSplash = false
            }
        }
    }
}

#Preview {
    ContentView()
}
