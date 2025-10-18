//
//  productsModel.swift
//  testingToday
//
//  Created by Ranadheer on 18/10/25.
//

import Foundation

struct ProductsModel: Codable, Identifiable {
    let id: Int
    let title: String
    let description: String
    let image: String
}
