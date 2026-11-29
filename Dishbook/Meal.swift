
import Foundation
import SwiftData

@Model
final class Meal {
    var name: String
    var notes: String
    var ingredients: [String]
    var dateCreated: Date
    var emoji: String
    
    init(name: String, notes: String = "", ingredients: [String] = [], dateCreated: Date = Date(), emoji: String = "🍽️") {
        self.name = name
        self.notes = notes
        self.ingredients = ingredients
        self.dateCreated = dateCreated
        self.emoji = emoji
    }
}
