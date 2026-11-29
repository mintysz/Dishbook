import SwiftUI

struct EmojiPickerView: View {

    private let emojis: [String] = [
        "🍽️", "🍝", "🍕", "🍔", "🌭", "🥪",
        "🌮", "🌯", "🥙", "🧆", "🥗", "🥘",
        "🍜", "🍲", "🍛", "🍚", "🍱", "🥟",
        "🍣", "🍤", "🍙", "🥡", "🐟", "🦐",
        "🥩", "🍗", "🍖", "🥓", "🍳", "🥚",
        "🥞", "🧇", "🥐", "🥯", "🍞", "🥣",
        "🥑", "🥦", "🥔", "🍄", "🧀", "🍟",
        "🍓", "🍎", "🍰", "🧁", "🍪", "🍦"
    ]
    
    private let columns = Array(
        repeating: GridItem(.flexible()),
        count: 6
    )
    
    @Binding var selectedEmoji: String
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        LazyVGrid(columns: columns) {
            ForEach(emojis, id: \.self) { emoji in
                Button {
                    selectedEmoji = emoji
                    dismiss()
                }
                label: {
                    Text(emoji)
                        .font(.largeTitle)
                }
            }
        }
    }
}

