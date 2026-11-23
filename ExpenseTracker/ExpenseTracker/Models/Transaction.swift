//
//  Transaction.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 21/11/2026.
//

import Foundation

enum TransactionType: String, Codable, Equatable {
    case income
    case expense
}

struct Transaction: Identifiable, Codable, Equatable {
    var id: UUID
    var amount: Double
    var category: String
    var description: String
    var date: Date
    var type: TransactionType

    init(
        id: UUID = UUID(),
        amount: Double,
        category: String,
        description: String,
        date: Date,
        type: TransactionType
    ) {
        self.id = id
        self.amount = amount
        self.category = category
        self.description = description
        self.date = date
        self.type = type
    }
}
