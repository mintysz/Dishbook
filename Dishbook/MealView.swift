import SwiftUI
import SwiftData

struct MealView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query private var meals: [Meal]
    @State private var showAdd = false
    @State private var mealToEdit: Meal? = nil
    @State private var selectedTags: Set<String> = []
    
    private var filteredMeals: [Meal] {
        let filteredMeals = meals.filter{meal in
            selectedTags.isSubset(of: meal.tags)
        }
        return filteredMeals
    }
    
    private var allTags: [String] {
        let allTags = meals.flatMap { meal in
            meal.tags
        }
        let uniqueTags = Set(allTags)
        return uniqueTags.sorted()
    }
    
    var body: some View {
        
        NavigationStack {
            VStack(spacing: 0){
                ScrollView(.horizontal, showsIndicators: false)
                {
                    HStack {
                        ForEach(allTags, id: \.self) {tag in
                            Button {
                                if selectedTags.contains(tag)
                                {
                                    selectedTags.remove(tag)
                                }
                                else
                                {
                                    selectedTags.insert(tag)
                                }
                            } label: {
                                Text(tag)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 4)
                                    .background(selectedTags.contains(tag) ? Color.accentColor : Color.clear)
                                    .foregroundStyle(selectedTags.contains(tag) ? Color.white : Color.accentColor)
                                    .clipShape(Capsule())
                                    .overlay {
                                        Capsule()
                                            .strokeBorder(Color.accentColor, lineWidth: 1)
                                    }
                            }
                        }
                    }
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                    
                    List {
                        ForEach(filteredMeals) {meal in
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
                                        ScrollView(.horizontal, showsIndicators: false) {
                                            HStack {
                                                ForEach(meal.tags, id: \.self) {tag in
                                                    Text(tag)
                                                        .font(.caption)
                                                        .padding(.horizontal, 8)
                                                        .padding(.vertical, 4)
                                                        .background(Color.accentColor.opacity(0.15))
                                                        .clipShape(Capsule())
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                        .onDelete { offsets in
                            let mealsToDeleteFrom = filteredMeals
                            
                            for index in offsets {
                                modelContext.delete(mealsToDeleteFrom[index])
                            }
                        }
                    }
                    .contentMargins(.top, 0, for: .scrollContent)
                }
                .sheet(item: $mealToEdit) { meal in
                    AddMealView(meal: meal)
                }
                .onChange(of: allTags) {
                    selectedTags = selectedTags.intersection(allTags)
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
}
