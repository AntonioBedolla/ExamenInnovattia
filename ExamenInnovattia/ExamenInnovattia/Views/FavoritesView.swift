//
//  FavoritesView.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import SwiftUI

struct FavoritesView: View {
    @EnvironmentObject var favoritesVM: FavoritesViewModel
    var body: some View {
        NavigationStack {
                    List(favoritesVM.favorites) { product in
                        NavigationLink(product.title) {
                            ProductDetailView(product: product)
                        }
                    }
                    .navigationTitle("Favoritos")
                }
    }
}
