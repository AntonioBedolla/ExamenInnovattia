//
//  ProductListView.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import SwiftUI

struct ProductListView: View {
    @StateObject var viewModel: ProductListViewModel
    let category: String
    @EnvironmentObject var favoritesVM: FavoritesViewModel
    
    var body: some View {
        List(viewModel.products) { product in
            NavigationLink(product.title) {
                ProductDetailView(product: product)
            }
            .swipeActions {
                Button {
                    favoritesVM.toggleFavorite(product)
                } label: {
                    Image(systemName: favoritesVM.isFavorite(product) ? "star.fill" : "star")
                }
                .tint(.yellow)
            }
        }
        .navigationTitle(category)
        .task {
            await viewModel.fetchProducts(for: category)
        }
    }
}
