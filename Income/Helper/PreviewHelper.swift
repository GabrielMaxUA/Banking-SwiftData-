//
//  PreviewHelper.swift
//  Income
//
//  Created by Max Gabriel on 2026-05-08.
//

import Foundation
import SwiftData

@MainActor //must be placed for preview to work and it must be on a MAIN Thread!!!!
class PreviewHelper {
  
  static let preview: ModelContainer = {
    let config = ModelConfiguration(isStoredInMemoryOnly: true) //allowing to store it in RAM so it is not persisted and strored in SD
    do {
      let container = try ModelContainer(for: TransactionModel.self, configurations: config)
      let transaction1 = TransactionModel(id: UUID(), title: "Groceries", type: .income, amount: 100.0, date: Date())
//      let transaction2 = TransactionModel(id: UUID(), title: "Salary", type: .income, amount: 3000.0, date: Date())
      container.mainContext.insert(transaction1)
      return container
    } catch {
      fatalError("Failed to create modelContainer for preview")
    }
    
  }()
  
}
