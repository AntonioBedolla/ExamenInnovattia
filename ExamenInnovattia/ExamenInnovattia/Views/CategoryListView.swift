//
//  CategoryListView.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import SwiftUI

struct CategoryListView: View {
    @StateObject var viewModel: CategoryListViewModel
    
    var body: some View {
        NavigationStack {
            List(viewModel.categories) { category in
                NavigationLink(category.name) {
                    ProductListView(
                        viewModel: ProductListViewModel(apiService: DependencyContainer.shared.apiService),
                        category: category.name
                    )
                }
            }
            .navigationTitle("Categorías")
            .task {
                await viewModel.fetchCategories()
            }
        }
    }
}
