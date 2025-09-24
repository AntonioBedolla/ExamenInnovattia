//
//  Category.swift
//  ExamenInnovattia
//
//  Created by Antonio Bedolla on 23/09/25.
//

import Foundation

struct Category: Identifiable, Codable, Equatable {
    var id: String { name }
    let name: String
}
