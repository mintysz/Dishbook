//
//  ContentView.swift
//  Dishbook
//
//  Created by minty on 26/11/2026.
//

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
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Meal.self, inMemory: true)
}
