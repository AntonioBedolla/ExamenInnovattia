//
//  ExamenInnovattiaApp.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import SwiftUI

@main
struct ExamenInnovattiaApp: App {
    @StateObject private var favoritesVM = FavoritesViewModel()
    var body: some Scene {
        WindowGroup {
            TabView {
                CategoryListView(
                    viewModel: CategoryListViewModel(apiService: DependencyContainer.shared.apiService)
                    )
                .tabItem {
                    Label("Categorías", systemImage: "list.bullet")
                }
                FavoritesView()
                    .environmentObject(favoritesVM)
                    .tabItem {
                        Label("Favoritos", systemImage: "star.fill")
                    }
            }
            .environmentObject(FavoritesViewModel())
        }
    }
}
