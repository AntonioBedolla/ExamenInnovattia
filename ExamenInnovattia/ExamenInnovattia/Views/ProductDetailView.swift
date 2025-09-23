//
//  ProductDetailView.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import SwiftUI

struct ProductDetailView: View {
    let product: Product
    @EnvironmentObject var favoritesVM: FavoritesViewModel
    var body: some View {
        ScrollView {
                    VStack(spacing: 20) {
                        AsyncImage(url: URL(string: product.image)) { image in
                            image.resizable().scaledToFit()
                        } placeholder: {
                            ProgressView()
                        }
                        Text(product.title).font(.title).bold()
                        Text(product.description)
                        Text("Precio: $\(product.price, specifier: "%.2f")")
                            .font(.headline)
                        Button {
                            favoritesVM.toggleFavorite(product)
                        } label: {
                            Label(favoritesVM.isFavorite(product) ? "Quitar de Favoritos" : "Agregar a Favoritos",
                                  systemImage: favoritesVM.isFavorite(product) ? "star.fill" : "star")
                                .padding()
                                .background(.yellow.opacity(0.2))
                                .cornerRadius(10)
                        }
                    }
                    .padding()
                }
                .navigationTitle("Detalle")
    }
}
