//
//  Ingredient+Ingredients.swift
//  Sample Foundation Models
//
//  Created by Jia Chen Yee on 7/21/25.
//

import Foundation

extension Ingredient {
    static let butter = Ingredient(category: .dairy, name: "Butter", emoji: "🧈")
    static let cheese = Ingredient(category: .dairy, name: "Cheese", emoji: "🧀")
    static let cream = Ingredient(category: .dairy, name: "Cream", emoji: "🍨")
    static let iceCream = Ingredient(category: .dairy, name: "Ice Cream", emoji: "🍦")
    static let milk = Ingredient(category: .dairy, name: "Milk", emoji: "🥛")
    static let yogurt = Ingredient(category: .dairy, name: "Yogurt", emoji: "🍶")
    
    static let barley = Ingredient(category: .grain, name: "Barley", emoji: "🌿")
    static let bread = Ingredient(category: .grain, name: "Bread", emoji: "🍞")
    static let cereal = Ingredient(category: .grain, name: "Cereal", emoji: "🥣")
    static let noodles = Ingredient(category: .grain, name: "Noodles", emoji: "🍜")
    static let oats = Ingredient(category: .grain, name: "Oats", emoji: "🌾")
    static let pasta = Ingredient(category: .grain, name: "Pasta", emoji: "🍝")
    static let quinoa = Ingredient(category: .grain, name: "Quinoa", emoji: "🟡")
    static let rice = Ingredient(category: .grain, name: "Rice", emoji: "🍚")
    
    static let bacon = Ingredient(category: .meat, name: "Bacon", emoji: "🥓")
    static let beef = Ingredient(category: .meat, name: "Beef", emoji: "🥩")
    static let chicken = Ingredient(category: .meat, name: "Chicken", emoji: "🍗")
    static let clams = Ingredient(category: .meat, name: "Clams", emoji: "🦪")
    static let crab = Ingredient(category: .meat, name: "Crab", emoji: "🦀")
    static let duck = Ingredient(category: .meat, name: "Duck", emoji: "🦆")
    static let egg = Ingredient(category: .meat, name: "Egg", emoji: "🥚")
    static let fish = Ingredient(category: .meat, name: "Fish", emoji: "🐟")
    static let lamb = Ingredient(category: .meat, name: "Lamb", emoji: "🐑")
    static let lobster = Ingredient(category: .meat, name: "Lobster", emoji: "🦞")
    static let octopus = Ingredient(category: .meat, name: "Octopus", emoji: "🐙")
    static let salmon = Ingredient(category: .meat, name: "Salmon", emoji: "🍣")
    static let sausage = Ingredient(category: .meat, name: "Sausage", emoji: "🌭")
    static let shrimp = Ingredient(category: .meat, name: "Shrimp", emoji: "🦐")
    static let squid = Ingredient(category: .meat, name: "Squid", emoji: "🦑")
    static let turkey = Ingredient(category: .meat, name: "Turkey", emoji: "🦃")
    
    static let apple = Ingredient(category: .produce, name: "Apple", emoji: "🍎")
    static let banana = Ingredient(category: .produce, name: "Banana", emoji: "🍌")
    static let bellPepper = Ingredient(category: .produce, name: "Bell Pepper", emoji: "🫑")
    static let broccoli = Ingredient(category: .produce, name: "Broccoli", emoji: "🥦")
    static let carrot = Ingredient(category: .produce, name: "Carrot", emoji: "🥕")
    static let cherry = Ingredient(category: .produce, name: "Cherry", emoji: "🍒")
    static let corn = Ingredient(category: .produce, name: "Corn", emoji: "🌽")
    static let cucumber = Ingredient(category: .produce, name: "Cucumber", emoji: "🥒")
    static let garlic = Ingredient(category: .produce, name: "Garlic", emoji: "🧄")
    static let grapes = Ingredient(category: .produce, name: "Grapes", emoji: "🍇")
    static let lemon = Ingredient(category: .produce, name: "Lemon", emoji: "🍋")
    static let lettuce = Ingredient(category: .produce, name: "Lettuce", emoji: "🥬")
    static let mushroom = Ingredient(category: .produce, name: "Mushroom", emoji: "🍄")
    static let onion = Ingredient(category: .produce, name: "Onion", emoji: "🧅")
    static let orange = Ingredient(category: .produce, name: "Orange", emoji: "🍊")
    static let peach = Ingredient(category: .produce, name: "Peach", emoji: "🍑")
    static let pineapple = Ingredient(category: .produce, name: "Pineapple", emoji: "🍍")
    static let strawberry = Ingredient(category: .produce, name: "Strawberry", emoji: "🍓")
    static let tomato = Ingredient(category: .produce, name: "Tomato", emoji: "🍅")
    static let watermelon = Ingredient(category: .produce, name: "Watermelon", emoji: "🍉")
    
    static let allIngredients: [Ingredient] = [
        butter, cheese, cream, iceCream, milk, yogurt,
        barley, bread, cereal, noodles, oats, pasta, quinoa, rice,
        bacon, beef, chicken, clams, crab, duck, egg, fish, lamb, lobster,
        octopus, salmon, sausage, shrimp, squid, turkey,
        apple, banana, bellPepper, broccoli, carrot, cherry, corn, cucumber,
        garlic, grapes, lemon, lettuce, mushroom, onion, orange, peach,
        pineapple, strawberry, tomato, watermelon
    ]
}
