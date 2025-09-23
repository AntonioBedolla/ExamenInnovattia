//
//  ProductServiceProtocol.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import Foundation

protocol ProductServiceProtocol {
    func fetchCategories() async throws -> [Category]
    func fetchProducts(category: String) async throws -> [Product]
    func fetchProductDetail(id: Int) async throws -> Product
}
