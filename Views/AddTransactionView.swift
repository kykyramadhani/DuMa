//
//  AddTransacionView.swift
//  DuMa
//
//  Created by Kyky on 10/03/26.
//
import SwiftUI

struct AddTransactionView: View {
    var budgetManager: BudgetManager
    @Environment(\.dismiss) var dismiss
    
    let predefinedCategories = ["Food", "Transport", "Shopping", "Bills", "Others"]
    
    @State private var selectedType: TransactionType = .expense
    @State private var selectedCategory = "Food"
    @State private var customCategory = ""
    @State private var amountString = ""
    @State private var desc = ""
    @State private var date = Date()
    
    private func getIconName(category: String) -> String {
            switch category {
            case "Food": return "fork.knife"
            case "Transport": return "car.fill"
            case "Shopping": return "cart.fill"
            case "Bills": return "doc.text.fill"
            default: return "bag.fill"
            }
        }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Add Transactions")
                .font(.largeTitle)
                .fontWeight(.bold)
                .padding(.horizontal)
            
            VStack(spacing: 15) {
                HStack {
                    Text("Type").bold()
                    Spacer()
                    Picker("Select type", selection: $selectedType) {
                        Text("Expense").tag(TransactionType.expense)
                        Text("Income").tag(TransactionType.income)
                    }
                    .pickerStyle(.menu)
                    .tint(.black)
                }
                
                HStack {
                    Text("Category").bold()
                    Spacer()
                    Picker("Select category", selection: $selectedCategory) {
                        ForEach(predefinedCategories, id: \.self) { category in
                            Text(category).tag(category)
                        }
                    }
                    .pickerStyle(.menu)
                    .tint(.black)
                }
                
                if selectedCategory == "Others" {
                    HStack {
                        Text("Specify").bold()
                        Spacer()
                        TextField("Enter custom category", text: $customCategory)
                            .multilineTextAlignment(.trailing)
                    }
                }
                
                HStack {
                    Text("Amount").bold()
                    Spacer()
                    TextField("Enter amount", text: $amountString)
                        .keyboardType(.decimalPad)
                        .multilineTextAlignment(.trailing)
                }
                
                HStack {
                    Text("Desc").bold()
                    Spacer()
                    TextField("Enter description", text: $desc)
                        .multilineTextAlignment(.trailing)
                }
                
                DatePicker("Date", selection: $date, displayedComponents: .date).bold()
                DatePicker("Time", selection: $date, displayedComponents: .hourAndMinute).bold()
            }
            .padding()
            .background(Color("DumaGreen"))
            .cornerRadius(20)
            .padding(.horizontal)
            
            HStack {
                Spacer()
                Button(action: {
                    if let amount = Double(amountString) {
                        let finalCategory = selectedCategory == "Others" ? (customCategory.isEmpty ? "New Item" : customCategory) : selectedCategory
                        let finalIcon = getIconName(category: selectedCategory)
                        
                        budgetManager.addTransaction(
                            title: finalCategory,
                            desc: desc,
                            amount: amount,
                            iconName: finalIcon,
                            type: selectedType,
                            date: date
                        )
                        dismiss()
                    }
                }) {
                    Text("Save")
                        .bold()
                        .foregroundColor(.black)
                        .padding(.horizontal, 30)
                        .padding(.vertical, 10)
                        .background(Color("DumaGreen"))
                        .cornerRadius(20)
                }
            }
            .padding(.horizontal)
            
            Spacer()
        }
        .padding(.top)
        .navigationTitle("Add Transaction")
        .navigationBarTitleDisplayMode(.inline)
    }
}
