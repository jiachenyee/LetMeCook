//
//  Ingredient.swift
//  Sample Foundation Models
//
//  Created by Jia Chen Yee on 7/21/25.
//

import Foundation

struct Ingredient: Identifiable, Hashable {
    var id: String {
        name
    }
    var category: Category
    var name: String
    var emoji: String
    
    enum Category: String, CaseIterable, CustomStringConvertible {
        case produce
        case meat
        case grain
        case dairy
        
        var description: String {
            switch self {
            case .produce: return "Produce"
            case .meat: return "Meat"
            case .grain: return "Grain"
            case .dairy: return "Dairy"
            }
        }
    }
}
