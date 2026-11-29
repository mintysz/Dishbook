//
//  Mealview.swift
//  Dishbook
//
//  Created by minty on 26/11/2026.
//

import SwiftUI
import SwiftData

struct MealView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query private var meals: [Meal]
    @State private var showAdd = false
    @State private var mealToEdit: Meal? = nil
    
    var body: some View {
        
        NavigationStack {
            List {
                ForEach(meals) {meal in
                    DisclosureGroup {
                        ForEach(meal.ingredients, id: \.self) {ingredient in
                            Text(ingredient)
                        }
                        Button {
                            mealToEdit = meal
                        } label: {
                            Label("Edit meal", systemImage: "pencil")
                        }
                    } label: {
                        HStack {
                            Text(meal.emoji)
                                .font(.largeTitle)
                            VStack(alignment: .leading, spacing: 4) {
                                Text(meal.name)
                                    .fontWeight(.bold)
                                if !meal.notes.isEmpty {
                                    Text(meal.notes)
                                        .font(.subheadline)
                                        .foregroundStyle(.secondary)
                                }
                            }
                        }
                    }
                }
                .onDelete { offsets in
                    for index in offsets {
                        modelContext.delete(meals[index])
                    }
                }
            }
            .sheet(item: $mealToEdit) { meal in
                AddMealView(meal: meal)
            }
            .navigationTitle("Meals")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showAdd = true
                    } label: {
                        Image(systemName: "plus")
                    }
                    .sheet(isPresented: $showAdd)
                    {
                        AddMealView()
                    }
                }
            }
        }
    }
}
