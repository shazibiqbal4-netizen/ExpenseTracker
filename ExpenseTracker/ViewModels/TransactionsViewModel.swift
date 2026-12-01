//
//  TransactionsViewModel.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 18/11/2026.
//

import Foundation
import Combine

@MainActor
class TransactionViewModel: ObservableObject {

    @Published var transactions: [Transaction] = []

    private let storageKey = "saved_transactions"

    init() {
        loadTransactions()
    }

    var totalIncome: Double {
        transactions
            .filter { $0.type == .income }
            .reduce(0) { $0 + $1.amount }
    }

    var totalExpense: Double {
        transactions
            .filter { $0.type == .expense }
            .reduce(0) { $0 + $1.amount }
    }

    var totalBalance: Double {
        totalIncome - totalExpense
    }

    func addTransaction(_ transaction: Transaction) {
        transactions.insert(transaction, at: 0)
        saveTransactions()
    }

    func income(inMonth date: Date) -> Double {
        transactions(inMonth: date)
            .filter { $0.type == .income }
            .reduce(0) { $0 + $1.amount }
    }

    func expense(inMonth date: Date) -> Double {
        transactions(inMonth: date)
            .filter { $0.type == .expense }
            .reduce(0) { $0 + $1.amount }
    }

    func balance(inMonth date: Date) -> Double {
        income(inMonth: date) - expense(inMonth: date)
    }

    func transactions(inMonth date: Date) -> [Transaction] {
        transactions.filter {
            Calendar.current.isDate($0.date, equalTo: date, toGranularity: .month)
        }
    }

    func groupedByDate(_ list: [Transaction]) -> [(date: Date, items: [Transaction])] {
        let grouped = Dictionary(grouping: list) {
            Calendar.current.startOfDay(for: $0.date)
        }

        return grouped.keys.sorted(by: >).map { day in
            let items = (grouped[day] ?? []).sorted { $0.date > $1.date }
            return (day, items)
        }
    }

    private func saveTransactions() {
        do {
            let data = try JSONEncoder().encode(transactions)
            UserDefaults.standard.set(data, forKey: storageKey)
        } catch {
            print("Failed to save transactions: \(error)")
        }
    }
    
    
    func deleteAllTransactions() {
        transactions.removeAll()
        UserDefaults.standard.removeObject(forKey: storageKey)
    }

    private func loadTransactions() {
        guard let data = UserDefaults.standard.data(forKey: storageKey) else { return }

        do {
            transactions = try JSONDecoder().decode([Transaction].self, from: data)
        } catch {
            print("Failed to load transactions: \(error)")
        }
    }
}



