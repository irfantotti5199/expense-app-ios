//
//  APIService.swift
//  products-app-ios
//
//  Created by Irfan on 15/02/26.
//

import Foundation

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case decodingFailed
    
}

protocol ExpenseServiceProtocol {
    func fetchExpenses(limit: Int, skip: Int) async throws -> [Expense]
    
}

final class ExpenseService: ExpenseServiceProtocol {
    func fetchExpenses(limit: Int, skip: Int) async throws -> [Expense] {
        guard let url = URL(string: "https://dummyjson.com/products?limit=\(limit)&skip=\(skip)") else {
            throw APIError.invalidURL
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        let decodedProducts = try JSONDecoder().decode(ProductModel.self, from: data)
        return decodedProducts.products
    }
}

