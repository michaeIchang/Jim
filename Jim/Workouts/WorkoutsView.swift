import SwiftData
import SwiftUI

struct WorkoutsView: View {
    @Query private var workouts: [Workout]
    @Environment(\.modelContext) private var modelContext
    @State private var showAddWorkout = false

    private var viewModel: WorkoutsViewModel {
        WorkoutsViewModel(modelContext: modelContext)
    }

    var body: some View {
        NavigationStack {
            List(workouts) { workout in
                NavigationLink(workout.name) {
                    WorkoutView(workout: workout)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Workouts")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Add Workout") {
                        showAddWorkout = true
                    }
                }
            }
            .sheet(isPresented: $showAddWorkout) {
                WorkoutFormView { name in
                    viewModel.addWorkout(name: name)
                }
            }
        }
    }
}

#Preview("Empty") {
    WorkoutsView()
        .modelContainer(for: Workout.self, inMemory: true)
}

#Preview("With Workouts") {
    let container = try! ModelContainer(for: Workout.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    container.mainContext.insert(Workout(name: "Workout 1"))
    container.mainContext.insert(Workout(name: "Workout 2"))
    container.mainContext.insert(Workout(name: "Workout 3"))
    return WorkoutsView()
        .modelContainer(container)
}
