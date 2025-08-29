//
//  Meal.swift
//  Let Me Cook
//
//  Created by Jia Chen Yee on 7/23/25.
//

import Foundation

enum Meal: String, CaseIterable {
    case breakfast
    case lunch
    case dinner
    case supper
    case snack
    
    var systemImage: String {
        switch self {
        case .breakfast: "sunrise"
        case .lunch: "sun.max"
        case .dinner: "sunset"
        case .supper: "moon.stars"
        case .snack: "fork.knife"
        }
    }
}
