//
//  MealPickerView.swift
//  Sample Foundation Models
//
//  Created by Jia Chen Yee on 7/21/25.
//

import SwiftUI

struct MealPickerView: View {
    
    @Binding var selectedMeal: Meal
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(Meal.allCases, id: \.self) { meal in
                    
                    Button {
                        withAnimation {
                            selectedMeal = meal
                        }
                    } label: {
                        Label(meal.rawValue.capitalized,
                              systemImage: meal.systemImage)
                        .symbolVariant(meal == selectedMeal ? .fill : .none)
                        .symbolEffect(.bounce, value: selectedMeal == meal)
                        .padding(.vertical, 8)
                        .padding(.horizontal)
                        .foregroundStyle(meal == selectedMeal ? Color.white : Color.primary)
                        .glassEffect(.regular.tint(meal == selectedMeal ? .blue : nil),
                                     in: .capsule)
                    }
                    .buttonStyle(.plain)
                }
            }
            .padding(.horizontal)
        }
        .scrollClipDisabled()
    }
}
