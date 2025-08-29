//
//  RecipePreviewView.swift
//  Sample Foundation Models
//
//  Created by Jia Chen Yee on 7/21/25.
//

import SwiftUI
import FoundationModels

struct RecipePreviewView: View {
    
    var meal: Meal
    var feeling: String
    var ingredients: [Ingredient]
    
    @State private var recipe: Recipe.PartiallyGenerated?
    
    var body: some View {
        Group {
            if let recipe {
                ScrollView {
                    VStack(alignment: .leading) {
                        Text(recipe.title ?? "")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .padding(.horizontal)
                        
                        if let description = recipe.description {
                            Text(description)
                                .foregroundStyle(.secondary)
                                .padding(.horizontal)
                                .padding(.bottom)
                        }
                        
                        if let ingredients = recipe.ingredients, !ingredients.isEmpty {
                            IngredientsView(ingredients: ingredients)
                        }
                        
                        if let steps = recipe.steps, !steps.isEmpty {
                            StepsView(steps: steps)
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            } else {
                ProgressView()
            }
        }
        .task {
            let instructions = """
        You are a recipe generator. The user will provide you with a prompt describing what they have and what kind of recipe they want, such as
        
        I have
        - eggs
        - spinach
        - cheese
        
        I would like to make breakfast
        And I am feeling: like eating a western breakfast
        
        The response should include the name of the recipe, a brief description, and a list of ingredients.
        
        For example:
        Recipe: Spinach and Cheese Omelette
        Description: A healthy and delicious omelette made with fresh spinach and cheese.
        Ingredients:
        - 2 eggs
        - 1 cup spinach
        - 1/2 cup cheese
        
        Do not use this example directly, but use it as a guide to format your response.
        
        You do not need to use all the ingredients provided, but those are the ingredients the user currently has available.
        """
            
            let session = LanguageModelSession(instructions: instructions)
            
            
            let prompt = """
                        I have
                        \(ingredients.map { "- \($0.name)" }.joined(separator: "\n"))
                        
                        Meal: \(meal.rawValue)
                        And I am feeling: \(feeling)
                    """
            
            let stream = session.streamResponse(to: prompt, generating: Recipe.self)
            
            do {
                for try await partial in stream {
                    withAnimation {
                        recipe = partial
                    }
                }
            } catch {
                print(error.localizedDescription)
            }
        }
    }
}
