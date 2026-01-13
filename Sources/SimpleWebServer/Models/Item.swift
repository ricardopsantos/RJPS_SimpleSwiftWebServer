//
//  Item.swift
//  SimpleWebServer
//
//  Created by Ricardo Santos on 19/04/2025.
//

struct Item: Codable, Identifiable {
    
    var id: String
    var value: CodableValue
    var unit: String
}
