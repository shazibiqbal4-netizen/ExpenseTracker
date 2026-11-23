//
//  DasboardView.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 14/11/2026.
//

import SwiftUI

struct DashboardView: View {

    @ObservedObject var viewModel: TransactionViewModel
    var onSeeAll: (() -> Void)? = nil

    @State private var selectedMonth = Date()

    private var monthTransactions: [Transaction] {
        viewModel.transactions(inMonth: selectedMonth)
    }

    private var groupedTransactions: [(date: Date, items: [Transaction])] {
        viewModel.groupedByDate(monthTransactions)
    }

    var body: some View {
        NavigationStack {
            ZStack {
                AppBackground()

                ScrollView {
                    VStack(spacing: 20) {
                        monthSelector

                        VStack(spacing: 10) {
                            Text("Total Balance")
                                .font(.title)
                                .foregroundStyle(.white)
                                .frame(maxWidth: .infinity)

                            Text("Rs. \(viewModel.balance(inMonth: selectedMonth), specifier: "%.0f")")
                                .font(.largeTitle)
                                .bold()
                                .foregroundStyle(.white)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(30)
                        .background(Color.orange)
                        .clipShape(RoundedRectangle(cornerRadius: 20))

                        HStack(spacing: 10) {
                            VStack(alignment: .leading, spacing: 10) {
                                Label("Income", systemImage: "arrow.down.left")
                                    .bold()

                                Text("Rs. \(viewModel.income(inMonth: selectedMonth), specifier: "%.0f")")
                                    .font(.title3)
                                    .bold()
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.green.opacity(0.40))
                            .clipShape(RoundedRectangle(cornerRadius: 15))

                            VStack(alignment: .leading, spacing: 10) {
                                Label("Expense", systemImage: "arrow.up.right")
                                    .bold()

                                Text("Rs. \(viewModel.expense(inMonth: selectedMonth), specifier: "%.0f")")
                                    .font(.title3)
                                    .bold()
                            }
                            .padding()
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.red.opacity(0.40))
                            .clipShape(RoundedRectangle(cornerRadius: 15))
                        }

                        HStack {
                            Text("Transactions")
                                .font(.headline)
                                .foregroundStyle(.white)
                                .bold()

                            Spacer()

                            Button("See All") {
                                onSeeAll?()
                            }
                            .foregroundStyle(Color.blue)
                        }

                        if groupedTransactions.isEmpty {
                            ContentUnavailableView(
                                "No Transactions",
                                systemImage: "tray",
                                description: Text("This month has no income or expense yet.")
                            )
                        } else {
                            ForEach(groupedTransactions, id: \.date) { group in
                                Text(group.date.formatted(date: .complete, time: .omitted))
                                    .font(.headline)
                                    .foregroundStyle(.orange)
                                    .frame(maxWidth: .infinity, alignment: .leading)

                                ForEach(group.items) { transaction in
                                    TransactionRowView(transaction: transaction)
                                }
                            }
                        }
                    }
                    .padding()
                }
                .toolbar {
                    ToolbarItem(placement: .topBarLeading) {
                        Text("Expense Tracker")
                            .foregroundStyle(.orange)
                            .font(.title)
                            .bold()
                    }
                }
            }
        }
    }

    private var monthSelector: some View {
        HStack {
            Button {
                selectedMonth = Calendar.current.date(byAdding: .month, value: -1, to: selectedMonth) ?? selectedMonth
            } label: {
                Image(systemName: "chevron.left")
                    .font(.headline)
                    .padding(8)
            }

            Spacer()

            Text(selectedMonth.formatted(.dateTime.month(.wide).year()))
                .font(.title3)
                .bold()

            Spacer()

            Button {
                selectedMonth = Calendar.current.date(byAdding: .month, value: 1, to: selectedMonth) ?? selectedMonth
            } label: {
                Image(systemName: "chevron.right")
                    .font(.headline)
                    .padding(8)
            }
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
        .background(Color.black.opacity(0.35))
        .overlay(
            RoundedRectangle(cornerRadius: 12)
                .stroke(Color.orange.opacity(0.7), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

#Preview {
    DashboardView(viewModel: TransactionViewModel())
}
