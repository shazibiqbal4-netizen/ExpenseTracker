////
////  TransactionRowView.swift
////  ExpenseTracker
////
//
//import SwiftUI
//
//struct TransactionRowView: View {
//    let transaction: Transaction
//
//    var body: some View {
//        HStack(spacing: 10) {
//            Image(systemName: transaction.type == .income ? "wallet.bifold" : "cart.fill")
//                .foregroundStyle(transaction.type == .income ? .green : .red)
//                .padding()
//                .background(
//                    transaction.type == .income
//                    ? Color.green.opacity(0.20)
//                    : Color.red.opacity(0.20)
//                )
//                .clipShape(RoundedRectangle(cornerRadius: 12))
//
//            VStack(alignment: .leading, spacing: 5) {
//                Text(transaction.category)
//                    .bold()
//                    .foregroundStyle(.white)
//
//                Text(
//                    transaction.date.formatted(
//                        date: .abbreviated,
//                        time: .omitted
//                    )
//                )
//                .font(.caption)
//                .foregroundStyle(.gray)
//
//                if !transaction.description.isEmpty {
//                    Text(transaction.description)
//                        .font(.caption)
//                        .foregroundStyle(.black)
//                }
//            }
//
//            Spacer()
//
//            Text(
//                "\(transaction.type == .income ? "+" : "-") Rs. \(transaction.amount, specifier: "%.0f")"
//            )
//            .bold()
//            .foregroundStyle(transaction.type == .income ? .green : .red)
//        }
//        .padding()
//        .background(Color.black.opacity(0.45))
//        .overlay(
//            RoundedRectangle(cornerRadius: 15)
//                .stroke(Color.black.opacity(0.35), lineWidth: 1)
//        )
//        .clipShape(RoundedRectangle(cornerRadius: 15))
//    }
//}

import SwiftUI

struct TransactionRowView: View {

    let transaction: Transaction

    var body: some View {

        HStack(spacing: 10) {

            Image(systemName: transaction.type == .income ? "wallet.bifold" : "cart.fill")
                .foregroundStyle(transaction.type == .income ? .green : .red)
                .padding()
                .background(
                    transaction.type == .income
                    ? Color.green.opacity(0.20)
                    : Color.red.opacity(0.20)
                )
                .clipShape(RoundedRectangle(cornerRadius: 12))

            VStack(alignment: .leading, spacing: 5) {

                Text(transaction.category)
                    .bold()
                    .foregroundStyle(.black)

                Text(
                    transaction.date.formatted(
                        date: .abbreviated,
                        time: .omitted
                    )
                )
                .font(.caption)
                .foregroundStyle(.black)

                if !transaction.description.isEmpty {
                    Text(transaction.description)
                        .font(.caption)
                        .foregroundStyle(.black)
                }
            }

            Spacer()

            Text(
                "\(transaction.type == .income ? "+" : "-") Rs. \(transaction.amount, specifier: "%.0f")"
            )
            .bold()
            .foregroundStyle(transaction.type == .income ? .green : .red)
        }
        .padding()
        .background(Color.gray.opacity(0.20))
        .overlay(
            RoundedRectangle(cornerRadius: 15)
                .stroke(Color.black.opacity(0.35), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 15))
    }
}
