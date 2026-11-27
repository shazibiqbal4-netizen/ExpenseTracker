//
//  TransactionView.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 18/11/2026.
//

import SwiftUI

struct TransactionsView: View {

    @ObservedObject var viewModel: TransactionViewModel

    @State private var searchText = ""
    @State private var selectedFilter = "All"
    @State private var showAddIncome = false
    @State private var showAddExpense = false

    private var filteredTransactions: [Transaction] {
        var result = viewModel.transactions

        if selectedFilter == "Income" {
            result = result.filter { $0.type == .income }
        } else if selectedFilter == "Expense" {
            result = result.filter { $0.type == .expense }
        }

        if !searchText.isEmpty {
            result = result.filter {
                $0.category.localizedCaseInsensitiveContains(searchText) ||
                $0.description.localizedCaseInsensitiveContains(searchText)
            }
        }

        return result.sorted { $0.date > $1.date }
    }

    private var groupedTransactions: [(date: Date, items: [Transaction])] {
        viewModel.groupedByDate(filteredTransactions)
    }

    var body: some View {
        NavigationStack {
            VStack(spacing: 15) {
                HStack {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.black)

                    TextField("Search Transactions", text: $searchText)
                        .foregroundStyle(.black)
                }
                .padding()
                .background(Color.gray.opacity(0.10))
                .clipShape(RoundedRectangle(cornerRadius: 20))

                HStack(spacing: 10){
                    filterButton("All")
                    filterButton("Income")
                    filterButton("Expense")
                }

                HStack(spacing: 10) {
                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 10) {
                            Label("Income", systemImage: "arrow.down.left")
                                .bold()

                            Text("Rs. \(viewModel.totalIncome, specifier: "%.0f")")
                                .font(.title3)
                                .bold()
                        }

                        Spacer()

                        Button {
                            showAddIncome = true
                        } label: {
                            Image(systemName: "plus")
                                .foregroundStyle(.green)
                                .font(.headline)
                                .padding(8)
                                .background(Color.white.opacity(0.8))
                                .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.green.opacity(0.90))
                    .clipShape(RoundedRectangle(cornerRadius: 15))

                    HStack(alignment: .top) {
                        VStack(alignment: .leading, spacing: 10) {
                            Label("Expense", systemImage: "arrow.up.right")
                                .bold()

                            Text("Rs. \(viewModel.totalExpense, specifier: "%.0f")")
                                .font(.title3)
                                .bold()
                        }

                        Spacer()

                        Button {
                            showAddExpense = true
                        } label: {
                            Image(systemName: "plus")
                                .foregroundStyle(.red)
                                .font(.headline)
                                .padding(8)
                                .background(Color.white.opacity(0.8))
                                .clipShape(Circle())
                        }
                        .buttonStyle(.plain)
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.red.opacity(0.90))
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                }

                ScrollView {
                    VStack(alignment: .leading, spacing: 15) {
                        if groupedTransactions.isEmpty {
                            ContentUnavailableView(
                                "No Transactions",
                                systemImage: "tray",
                                description: Text("Your transactions will appear here.")
                            )
                            .foregroundStyle(Color.black.opacity(0.70))
                        } else {
                            ForEach(groupedTransactions, id: \.date) { group in
                                Text(group.date.formatted(date: .complete, time: .omitted))
                                    .font(.headline)
                                    .foregroundStyle(.black)
                                    .frame(maxWidth: .infinity, alignment: .leading)

                                ForEach(group.items) { transaction in
                                    TransactionRowView(transaction: transaction)
                                }
                            }
                        }
                    }
                }
            }
            .padding()
            .appBackground()
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Text("Transaction")
                        .foregroundStyle(.black)
                        .font(.title)
                        .bold()
                }
            }
            .sheet(isPresented: $showAddIncome) {
                AddIncomeView(viewModel: viewModel)
            }
            .sheet(isPresented: $showAddExpense) {
                AddExpenseView(viewModel: viewModel)
            }
        }
    }

    private func filterButton(_ title: String) -> some View {
        Button {
            selectedFilter = title
        } label: {
            Text(title)
                .bold()
                .font(.title3)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 10)
                .foregroundStyle(selectedFilter == title ? .white : .black)
                .background(selectedFilter == title ? Color.blue : Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 20))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    TransactionsView(viewModel: TransactionViewModel())
}
