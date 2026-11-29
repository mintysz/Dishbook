import SwiftUI

struct TagFilterView: View {
    let allTags: [String]
    @Binding var selectedTags: Set<String>

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(allTags, id: \.self) { tag in
                    Button {
                        if selectedTags.contains(tag) {
                            selectedTags.remove(tag)
                        } else {
                            selectedTags.insert(tag)
                        }
                    } label: {
                        Text(tag)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(selectedTags.contains(tag) ? Color.accentColor : Color.clear)
                            .foregroundStyle( selectedTags.contains(tag)
                                    ? AppColors.background
                                    : AppColors.darkPink
                            )
                            .clipShape(Capsule())
                            .overlay {
                                Capsule()
                                    .strokeBorder(Color.accentColor, lineWidth: 1)
                            }
                    }
                }
            }
        }
        .fixedSize(horizontal: false, vertical: true)
        .padding(.horizontal)
        .padding(.vertical, 8)
    }
}
