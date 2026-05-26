//
//  BudgetManager.swift
//  DuMa
//
//  Created by Kyky on 10/03/26.
//

import SwiftUI
import Observation

@Observable
class BudgetManager {
    var transactions: [TransactionItem] = [
        TransactionItem(iconName: "fork.knife", title: "Lunch", desc:"Bakso", amount: 50000, type: .expense, date:Date()),
        TransactionItem(iconName: "house.fill", title: "Furnitures", desc:"Beli lemari", amount: 200000, type: .expense, date:Date()),
        TransactionItem(iconName: "cross.case.fill", title: "Medicines", desc:"Beli obat", amount: 80000, type: .expense, date: Date()),
    ]
    
    let monthlyBudget: Double = 1500000
    
    var totalExpenses: Double {
        var total = 0.0
        for tx in transactions {
            if tx.type == .expense {
                total += tx.amount
            }
        }
        return total
    }
    
    var totalIncome: Double {
        var total = 0.0
        for tx in transactions {
            if tx.type == .income {
                total += tx.amount
            }
        }
        return total
    }
    
    var totalBalance: Double {
        let initialBalance = 1500000.0
        return initialBalance + totalIncome - totalExpenses
    }
    
    var remainingBudget: Double {
        monthlyBudget - totalExpenses
    }
    
    func addTransaction(title: String, desc:String, amount: Double, iconName: String, type: TransactionType, date:Date) {
        let newTx = TransactionItem(iconName: iconName, title: title, desc: desc, amount: amount, type: type, date: date)
        transactions.insert(newTx, at: 0)
    }
}
