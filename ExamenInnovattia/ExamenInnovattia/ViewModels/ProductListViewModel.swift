//
//  ProductListViewModel.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import Foundation

@MainActor
class ProductListViewModel: ObservableObject {
    @Published var products: [Product] = []
    @Published var isLoading = false
    
    private let apiService: ProductServiceProtocol
    
    init(apiService: ProductServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchProducts(for category: String) async {
        isLoading = true
        do {
            products = try await apiService.fetchProducts(category: category)
        } catch {
            print("Error cargando productos: \(error)")
        }
        isLoading = false
    }
}
