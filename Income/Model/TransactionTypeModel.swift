//
//  TransactionTypeModel.swift
//  Income
//
//

import Foundation

enum TransactionType: String, CaseIterable, Identifiable, Codable { //adding codable so the data will be coded/formatted in a SwiftData format in order to be stored/saved
    case income, expense
    var id: Self { self }
    
    var title: String {
        switch self {
        case .income:
            return "Income"
        case .expense:
            return "Expense"
        }
    }
}
