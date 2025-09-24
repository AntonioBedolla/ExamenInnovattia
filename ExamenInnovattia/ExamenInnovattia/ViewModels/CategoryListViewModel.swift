//
//  CategoryListViewModel.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import Foundation

@MainActor
class CategoryListViewModel: ObservableObject {
    @Published var categories: [Category] = []
    @Published var isLoading = false
    
    private let apiService: ProductServiceProtocol
    
    init(apiService: ProductServiceProtocol) {
        self.apiService = apiService
    }
    
    func fetchCategories() async {
        isLoading = true
        do {
            categories = try await apiService.fetchCategories()
        } catch {
            print("Error cargando categorías: \(error)")
        }
        isLoading = false
    }
}
