
import SwiftUI
import SwiftData

struct MealView: View {
    @Environment(\.modelContext) private var modelContext
    @Query private var meals: [Meal]
    
    @State private var showAdd = false
    @State private var mealToEdit: Meal? = nil
    @State private var selectedTags: Set<String> = []
    
    private var filteredMeals: [Meal] {
        MealFiltering.filteredMeals(meals: meals, selectedTags: selectedTags)
    }
    
    private var allTags: [String] {
        MealFiltering.allTags(meals: meals)
    }
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                
                TagFilterView(
                    allTags: allTags,
                    selectedTags: $selectedTags
                )
                .padding(.bottom, 8)
                
                if meals.isEmpty {
                    ContentUnavailableView {
                        Label("No meals yet", systemImage: "book")
                    } description: {
                        Text("Start building your personal dishbook!")
                    } actions: {
                        Button("Add a meal") {
                            showAdd = true
                        }
                        .buttonStyle(.borderedProminent)
                    }
                    .transition(
                        .move(edge: .bottom)
                            .combined(with: .opacity)
                    )
                } else if filteredMeals.isEmpty {
                    ContentUnavailableView {
                        Label("No matching meals", systemImage: "line.3.horizontal.decrease.circle")
                    } description: {
                        Text("Try changing your selected filters.")
                    } actions: {
                        Button("Clear filters") {
                            selectedTags.removeAll()
                        }
                    }
                    .transition(
                        .move(edge: .bottom)
                            .combined(with: .opacity)
                    )
                } else {
                    
                    List {
                        ForEach(filteredMeals) { meal in
                            DisclosureGroup {
                                ForEach(meal.ingredients, id: \.self) { ingredient in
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
                                                ForEach(meal.tags, id: \.self) { tag in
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
                    .scrollContentBackground(.hidden)
                    .contentMargins(.top, 0, for: .scrollContent)
                }
            }
            .animation(.easeInOut(duration: 0.35), value: filteredMeals.isEmpty)
            .animation(.easeInOut(duration: 0.35), value: meals.isEmpty)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(AppColors.background)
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
                }
            }
            .sheet(isPresented: $showAdd) {
                AddMealView()
            }
        }
    }
}
