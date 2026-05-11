//
//  IncomeApp.swift
//  Income
//
//

import SwiftUI
import SwiftData//!!!
//MARK: - WE MUST create a container responsible for observing all our models @Model for manipulations
@main
struct IncomeApp: App {
    var body: some Scene {
        WindowGroup {
            HomeView()
            .modelContainer(for: [
              TransactionModel.self //!! if you have more then one @Modfel -> just add it to array but all must be listed in order to be observed!!!
            ])
        }
    }
}
