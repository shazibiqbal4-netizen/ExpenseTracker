//
//  DashboardViewModel.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 14/11/2026.
//


import Foundation
import Combine

@MainActor
class DashboardViewModel: ObservableObject {

    @Published var totalBalance = 25000.0
    @Published var totalIncome = 40000.0
    @Published var totalExpense = 15000.0

}
