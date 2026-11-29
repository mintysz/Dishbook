import SwiftUI
import SwiftData

struct ContentView: View {
  
    var body: some View {
        TabView {
            MealView()
                .tabItem {
                    Label("Meals", systemImage: "book")
                }

            WheelView()
                .tabItem {
                    Label("Wheel", systemImage: "rays")
                }
        }
        .tint(AppColors.darkPink)
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Meal.self, inMemory: true)
}
