//
//  ExpenseViewModel.swift
//  products-app-ios
//
//  Created by Irfan on 15/02/26.
//

import Foundation


@MainActor
class ExpenseViewModel {
    private let service: ExpenseServiceProtocol
    private(set) var expenses: [Expense] = []
    private var skip = 0
    private let limit = 10
    private var isLoading = false
    
    init(service: ExpenseServiceProtocol = ExpenseService()) {
        self.service = service
    }
    
    func fetchInitialData() async {
        skip = 0
        expenses.removeAll()
        await loadMore()
    }
    
    func loadMore() async {
        guard !isLoading else {
            return
        }
        
        isLoading = true
        
        do {
            let newData = try await service.fetchExpenses(limit: limit, skip: skip)
            expenses.append(contentsOf: newData)
            skip += limit
        } catch {
            print("API Error")
        }
        isLoading = false
    }
    
    
    func deleteExpenses(at index: Int) {
        expenses.remove(at: index)
    }
    
    
}
