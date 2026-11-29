import SwiftData
import SwiftUI

struct WheelView: View {
    
    @Query private var meals: [Meal]
    @State private var rotation: Double = 0
    @State private var winningMeal: Meal? = nil
    @State private var isSpinning = false
    
    private let colors: [Color] = [
        .blue, .orange, .green,
        .pink, .purple, .yellow
    ]
    
    private var segmentAngle: Double {
        if meals.isEmpty {
            return 0
        }
        else {
            return 360/Double(filteredMeals.count)
        }
    }
    
    @State private var selectedTags: Set<String> = []

    private var allTags: [String] {
        MealFiltering.allTags(meals: meals)
    }

    private var filteredMeals: [Meal] {
        MealFiltering.filteredMeals(
            meals: meals,
            selectedTags: selectedTags
        )
    }
    
    var body: some View {
        NavigationStack
        {
            if meals.isEmpty {
                ContentUnavailableView {
                    Label("Nothing to spin yet", systemImage: "rays")
                } description: {
                    Text("Add a few meals to use the wheel")
                }
                .transition(
                    .move(edge: .bottom)
                        .combined(with: .opacity)
                )
            }
            else if filteredMeals.isEmpty {
                ContentUnavailableView {
                    Label("No matching meals",
                          systemImage: "line.3.horizontal.decrease.circle")
                } description: {
                    Text("Try changing your selected filters.")
                } actions: {
                    Button("Clear filters") {
                        selectedTags.removeAll()
                    }
                    .buttonStyle(.borderedProminent)
                }
                .transition(
                    .move(edge: .bottom)
                        .combined(with: .opacity)
                )
            } else {
                VStack(spacing: 0)
                    {
                        Text("What's cooking,\ngood looking?")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                            .foregroundStyle(AppColors.darkPink)
                            .multilineTextAlignment(.center)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 24)
                            .background(AppColors.lightPink)
                            .clipShape(RoundedRectangle(cornerRadius: 24))
                            .padding(.horizontal, 16)
                            .padding(.bottom, 12)
                        TagFilterView(
                            allTags: allTags,
                            selectedTags: $selectedTags
                        )
                        .disabled(isSpinning)
                        Spacer()
                        ZStack {
                            ForEach(filteredMeals.indices, id: \.self) { index in
                                let startAngle = (Double(index) * segmentAngle)
                                let endAngle = (Double(index + 1) * segmentAngle)
                                let midAngle = ((startAngle+endAngle)/2)
                                let radians = Angle.degrees(midAngle).radians
                                WheelSegment(
                                    startAngle: .degrees(startAngle),
                                    endAngle: .degrees(endAngle)
                                )
                                .fill(colors[index % colors.count])
                                VStack
                                {
                                    Text(filteredMeals[index].emoji)
                                        .font(.title)
                                    Text(filteredMeals[index].name)
                                        .font(.caption)
                                        .fontWeight(.semibold)
                                        .multilineTextAlignment(.center)
                                        .lineLimit(3)
                                        .minimumScaleFactor(0.6)
                                        .frame(maxWidth: 70)
                                        .foregroundStyle(Color.black.opacity(0.85))
                                }
                                    .offset(x: 90*cos(radians), y: 90*sin(radians))
                            }
                        }
                        .frame(width: 300, height: 300)
                        .rotationEffect(.degrees(rotation))
                        .overlay(alignment: .top) {
                            Image(systemName: "arrowtriangle.down.fill")
                                .font(.title)
                                .offset(y: -15)
                        }
                        Spacer()
                        Button
                        {
                            isSpinning = true
                            withAnimation(.easeOut(duration: 1)) {
                                rotation += 1080+Double.random(in: 0..<360)
                            } completion: {
                            winningMeal = getWinningMeal()
                                isSpinning = false
                            }
                        }
                        label: {
                            Text("Spin the wheel!")
                                .font(.headline)
                                .frame(maxWidth: .infinity)
                                .padding(.vertical, 8)
                        }
                        .buttonStyle(.borderedProminent)
                        .controlSize(.large)
                        .tint(Color(red: 0.65, green: 0.28, blue: 0.40))
                        .padding(.horizontal, 24)
                        .padding(.bottom, 20)
                        .disabled(isSpinning)
                    }
                    .onChange(of: allTags) {
                        selectedTags = selectedTags.intersection(allTags)
                    }
                    .navigationTitle("The Wheel")
                    .navigationBarTitleDisplayMode(.inline)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(AppColors.background)
                    .sheet(item: $winningMeal) { meal in
                        VStack(spacing: 16) {
                            Text("Tonight's meal is...")
                                .font(.headline)
                                .foregroundStyle(AppColors.darkPink)

                            Text(meal.emoji)
                                .font(.system(size: 75))
                                .frame(width: 120, height: 120)
                                .background(AppColors.lightPink)
                                .clipShape(Circle())

                            Text(meal.name)
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundStyle(AppColors.darkPink)
                                .multilineTextAlignment(.center)

                            Text("The wheel has spoken!")
                                .font(.subheadline)
                                .foregroundStyle(AppColors.darkPink.opacity(0.7))

                            Button {
                                winningMeal = nil
                            } label: {
                                Text("Let's cook!")
                                    .font(.headline)
                                    .frame(maxWidth: .infinity)
                                    .padding(.vertical, 8)
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(AppColors.darkPink)
                            .controlSize(.large)
                        }
                        .padding(24)
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                        .overlay {
                            ConfettiView()
                        }
                        .presentationDetents([.fraction(0.50)])
                        .presentationBackground(AppColors.background)
                        .presentationDragIndicator(.visible)
                    }
            }
        }
        .animation(.easeInOut(duration: 0.1), value: filteredMeals.isEmpty)
        .animation(.easeInOut(duration: 0.1), value: meals.isEmpty)
    }
    
    private func getWinningMeal() -> Meal {
        var angle = 270 - rotation.truncatingRemainder(dividingBy: 360)
        if angle < 0
        {
            angle += 360
        }
        let ind = Int(angle / segmentAngle)
        return filteredMeals[ind]
    }
    
}

