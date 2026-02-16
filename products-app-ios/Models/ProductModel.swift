//
//  ProductModel.swift
//  products-app-ios
//
//  Created by Irfan on 15/02/26.
//

import Foundation

struct ProductModel: Codable {
    let products: [Expense]
}

struct Expense: Codable {
    let id: Int
    let title: String
    let price: Double
    let category: String
}

