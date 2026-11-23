//
//  AddExpenseView.swift
//  ExpenseTracker
//
//  Created by MacBook Pro on 19/11/2026.
//

import SwiftUI

struct AddExpenseView: View {

    @ObservedObject var viewModel: TransactionViewModel

    @State private var amount = ""
    @State private var selectedCategory = "Fuel"
    @State private var description = ""
    @State private var selectedDate = Date()
    @State private var showValidationMessage = false

    @Environment(\.dismiss) private var dismiss

    private let categories = ["Fuel", "Restaurant", "Gym", "Grocery", "Electricity", "Other"]

    private var parsedAmount: Double? {
        Double(amount.replacingOccurrences(of: ",", with: ""))
    }

    private var canSave: Bool {
        guard let value = parsedAmount else { return false }
        return value > 0 && !selectedCategory.isEmpty
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Amount")
                        .font(.title)
                        .bold()
                        .foregroundStyle(.orange)

                    HStack {
                        Text("Rs:")
                            .bold()
                            .foregroundStyle(.white)

                        TextField("Enter Amount", text: $amount)
                            .keyboardType(.decimalPad)
                            .foregroundStyle(.white)
                    }
                    .padding()
                    .background(Color.black.opacity(0.40))
                    .clipShape(RoundedRectangle(cornerRadius: 20))

                    Text("Select Category")
                        .font(.title3)
                        .bold()
                        .foregroundStyle(.orange)

                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 110), spacing: 10)], spacing: 10) {
                        ForEach(categories, id: \.self) { category in
                            Button {
                                selectedCategory = category
                            } label: {
                                Text(category)
                                    .font(.subheadline)
                                    .bold()
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 10)
                                    .foregroundStyle(selectedCategory == category ? .black : .white)
                                    .background(selectedCategory == category ? Color.orange : Color.black.opacity(0.45))
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    Text("Description")
                        .font(.title2)
                        .bold()
                        .foregroundStyle(.orange)

                    TextField("Description", text: $description, axis: .vertical)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, minHeight: 50, alignment: .topLeading)
                        .lineLimit(4...6)
                        .padding()
                        .background(Color.black.opacity(0.40))
                        .clipShape(RoundedRectangle(cornerRadius: 10))

                    DatePicker("Date", selection: $selectedDate, displayedComponents: .date)
                        .bold()
                        .foregroundStyle(.white)
                        .tint(.orange)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.black.opacity(0.40))
                        .clipShape(RoundedRectangle(cornerRadius: 20))

                    if showValidationMessage && !canSave {
                        Text("Please enter an amount greater than 0.")
                            .foregroundStyle(.red)
                            .font(.subheadline)
                    }

                    Button(action: saveExpense) {
                        Text("Save")
                            .bold()
                            .font(.title2)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 14)
                            .background(Color.orange)
                            .foregroundStyle(.black)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    .buttonStyle(.plain)
                }
                .padding()
            }
            .appBackground()
            .navigationTitle("Add Expense")
            .toolbarBackground(Color.black, for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Back") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveExpense()
                    }
                }
            }
        }
    }

    private func saveExpense() {
        guard canSave, let amountValue = parsedAmount else {
            showValidationMessage = true
            return
        }

        let newExpense = Transaction(
            amount: amountValue,
            category: selectedCategory,
            description: description,
            date: selectedDate,
            type: .expense
        )

        viewModel.addTransaction(newExpense)
        dismiss()
    }
}

#Preview {
    AddExpenseView(viewModel: TransactionViewModel())
}
