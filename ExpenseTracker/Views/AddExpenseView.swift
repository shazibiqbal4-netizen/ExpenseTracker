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
                        .foregroundStyle(.black)

                    HStack {
                        Text("Rs:")
                            .bold()
                            .foregroundStyle(.black)

                        TextField("Enter Amount", text: $amount)
                            .keyboardType(.decimalPad)
                            .foregroundStyle(.black)
                    }
                    .padding()
                    .background(Color.gray.opacity(0.2))
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .overlay {
                         RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.black.opacity(0.7), lineWidth: 1)
                    }
                    Text("Select Category")
                        .font(.title3)
                        .bold()
                        .foregroundStyle(.black)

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
                                    .foregroundStyle(selectedCategory == category ? .white : .black)
                                    .background(selectedCategory == category ? Color.blue : Color.white.opacity(0.90))
                                    .clipShape(RoundedRectangle(cornerRadius: 10))
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    Text("Description")
                        .font(.title2)
                        .bold()
                        .foregroundStyle(.black)

                    TextField("Description", text: $description, axis: .vertical)
                        .foregroundStyle(.black)
                        .frame(maxWidth: .infinity, minHeight: 50, alignment: .topLeading)
                        .lineLimit(4...6)
                        .padding()
                        .background(Color.gray.opacity(0.2))
                        .overlay{
                         RoundedRectangle(cornerRadius: 10)
                         .stroke(Color.black.opacity(0.7), lineWidth: 1)

                    }
                    DatePicker("Date", selection: $selectedDate, displayedComponents: .date)
                        .bold()
                        .foregroundStyle(.black)
                        .tint(.black)
                        .padding()
                        .frame(maxWidth: .infinity)
                        .background(Color.gray.opacity(0.2))
                        .clipShape(RoundedRectangle(cornerRadius: 20))
                        .overlay{
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.black.opacity(0.7), lineWidth: 1)
                        }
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
                            .background(Color.blue)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 10))
                    }
                    .buttonStyle(.plain)
                }
                .padding()
            }
            .appBackground()
            .navigationTitle("Add Expense")
            .toolbarBackground(LinearGradient(colors:[Color(red: 0.95, green: 0.96, blue:0.98),
                                                      Color(red: 0.91, green: 0.94, blue: 0.98)],
                                                      startPoint: .top, endPoint: .bottom), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
            .toolbarColorScheme(.light, for: .navigationBar)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Back") {
                        dismiss()
                    }
                    .backgroundStyle(Color.black)
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveExpense()
                    }
                    .backgroundStyle(Color.black)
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
