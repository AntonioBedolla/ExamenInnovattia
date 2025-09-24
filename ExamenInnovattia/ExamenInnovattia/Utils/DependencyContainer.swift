//
//  DependencyContainer.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import Foundation

class DependencyContainer {
    static let shared = DependencyContainer()

    // Cambia aquí entre Mock o Real sin tocar nada más
    
    //var apiService: ProductServiceProtocol = MockAPIService()
    var apiService: ProductServiceProtocol = APIService()
}
