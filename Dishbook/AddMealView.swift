//
//  AddMealView.swift
//  Dishbook
//
//  Created by minty on 26/11/2026.
//
import SwiftUI
import SwiftData

struct AddMealView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var name: String = ""
    @State private var notes: String = ""
    @State private var ingredients: [String] = []
    @State private var emoji: String = "🍽️"
    @State private var newIngredient: String = ""
    @State private var showEmojiPicker = false
    let meal: Meal?
    
    init(meal: Meal? = nil) {
        self.meal = meal
        _name = State(initialValue: meal?.name ?? "")
        _notes = State(initialValue: meal?.notes ?? "")
        _ingredients = State(initialValue: meal?.ingredients ?? [])
        _emoji = State(initialValue: meal?.emoji ?? "🍽️")
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                Text(emoji)
                    .font(.system(size: 60))
                Button("Change the emoji"){
                    showEmojiPicker = true
                }
                Form {
                    Section("Meal name") {
                        TextField("Add a meal name", text: $name)
                    }
                    Section("Ingredients")
                    {
                        ForEach(ingredients, id: \.self) {
                            item in
                            Text(item)
                        }
                        .onDelete { offsets in
                            ingredients.remove(atOffsets: offsets)
                        }
                        HStack {
                            TextField("Add an ingredient", text: $newIngredient)
                            Button {
                                if !newIngredient.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                                    ingredients.append(newIngredient.trimmingCharacters(in: .whitespacesAndNewlines))
                                    newIngredient = ""
                                }
                            } label: {
                                Image(systemName: "plus.circle")
                            }
                        }
                    }
                    
                    Section("Notes") {
                        TextField("Add some notes", text: $notes)
                    }
                }
                .sheet(isPresented: $showEmojiPicker)
                {
                    EmojiPickerView(selectedEmoji: $emoji)
                        .presentationDetents([.medium])
                }
            }
            .navigationTitle(meal == nil ? "Add a meal" : "Edit meal")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button {
                        dismiss()
                    } label: {
                        Text("Cancel")
                    }
                }
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        saveMeal()
                    } label: {
                        Text("Save")
                    }
                    .disabled(name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
        }
    }
    
    private func saveMeal() {
        if let meal = meal {
            meal.name = name
            meal.notes = notes
            meal.ingredients = ingredients
            meal.emoji = emoji
        } else {
            let newMeal = Meal(
                name: name,
                notes: notes,
                ingredients: ingredients,
                dateCreated: Date(),
                emoji: emoji
            )
            modelContext.insert(newMeal)
        }
        dismiss()
    }
    
}

