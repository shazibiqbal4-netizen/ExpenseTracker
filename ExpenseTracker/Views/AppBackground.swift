//
//  AppBackground.swift
//  ExpenseTracker
//

import SwiftUI

struct AppBackground: View {
    var body: some View {
        LinearGradient(
            colors: [
                Color(red: 0.95, green: 0.96, blue: 0.98),
                Color(red: 0.91, green: 0.94, blue: 0.98)
            ],
            startPoint: .top,
            endPoint: .bottom
        )
        .ignoresSafeArea()
    }
}

extension View {
    func appBackground() -> some View {
        background(AppBackground())
    }
}


//import SwiftUI
//
//struct AppBackground: View {
//    @Environment(\.colorScheme) private var colorScheme
//
//    var body: some View {
//        LinearGradient(
//            colors: colorScheme == .dark
//                ? [
//                    Color(red: 0.07, green: 0.06, blue: 0.06),   // near-black warm
//                    Color(red: 0.18, green: 0.08, blue: 0.00)    // deep brown
//                  ]
//                : [
//                    Color(red: 1.00, green: 0.99, blue: 0.97),   // warm white
//                    Color(red: 1.00, green: 0.93, blue: 0.84)    // soft peach
//                  ],
//            startPoint: .top,
//            endPoint: .bottom
//        )
//        .ignoresSafeArea()
//    }
//}
//
//extension View {
//    func appBackground() -> some View {
//        background(AppBackground())
//    }
//}
