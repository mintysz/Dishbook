import Foundation

struct MealFiltering {
    
    static func allTags(meals: [Meal]) -> [String] {
        let allTags = meals.flatMap { meal in
            meal.tags
        }
        let uniqueTags = Set(allTags)
        return uniqueTags.sorted()
    }
    
    static func filteredMeals(meals: [Meal], selectedTags : Set<String>) -> [Meal] {
            let filteredMeals = meals.filter { meal in
                selectedTags.isSubset(of: meal.tags)
            }
            return filteredMeals
        }
    }
    

