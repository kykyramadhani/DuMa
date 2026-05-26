//
//  Transaction.swift
//  DuMa
//
//  Created by Kyky on 10/03/26.
//


import Foundation

struct TransactionItem: Identifiable {
    let id = UUID()
    let iconName: String
    let title: String
    let desc: String
    let amount: Double
    let type: TransactionType
    let date: Date
}

enum TransactionType {
    case income
    case expense
}
