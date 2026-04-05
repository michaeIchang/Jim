import SwiftUI

struct WorkoutView: View {
    let workout: Workout
    @State private var recordingExercise: Exercise?
    @State private var editingExercise: Exercise?
    @State private var statsExercise: Exercise?
    @State private var showAddExercise = false
    @State private var showRename = false

    var body: some View {
        List(workout.exercises) { exercise in
            HStack {
                Text(exercise.name)
                Spacer()
                Button("Edit") {
                    editingExercise = exercise
                }
                .buttonStyle(.bordered)
                Button("Record") {
                    recordingExercise = exercise
                }
                .buttonStyle(.bordered)
                if !exercise.records.isEmpty {
                    Button("Stats") {
                        statsExercise = exercise
                    }
                    .buttonStyle(.bordered)
                }
            }
        }
        .scrollContentBackground(.hidden)
        .background(Color(.systemGroupedBackground))
        .padding(.top, 8)
        .navigationTitle(workout.name)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Rename") {
                    showRename = true
                }
            }
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Add Exercise") {
                    showAddExercise = true
                }
            }
        }
        .alert("Rename Workout", isPresented: $showRename) {
            TextField("Name", text: Binding(
                get: { workout.name },
                set: { workout.name = $0 }
            ))
            Button("Save") {}
            Button("Cancel", role: .cancel) {}
        }
        .sheet(isPresented: $showAddExercise) {
            ExerciseFormView { exercise in
                workout.exercises.append(exercise)
            }
        }
        .sheet(item: $editingExercise) { exercise in
            ExerciseFormView(exercise: exercise) { updated in
                exercise.name = updated.name
                exercise.warmUpSetsLower = updated.warmUpSetsLower
                exercise.warmUpSetsUpper = updated.warmUpSetsUpper
                exercise.workingSets = updated.workingSets
                exercise.repRangeLower = updated.repRangeLower
                exercise.repRangeUpper = updated.repRangeUpper
                exercise.restLower = updated.restLower
                exercise.restUpper = updated.restUpper
            }
        }
        .sheet(item: $recordingExercise) { exercise in
            NavigationStack {
                ExerciseView(exercise: exercise)
            }
        }
        .sheet(item: $statsExercise) { exercise in
          NavigationStack {
            StatsView(exercise: exercise)
          }
        }
    }
}

#Preview {
    NavigationStack {
        WorkoutView(workout: Workout(name: "Workout 1", exercises: [
            Exercise(name: "Leg Press", warmUpSets: 2...4, workingSets: 3, repRange: 6...9, rest: 180.0...240.0, records: [
                Record(date: .now.addingTimeInterval(-86400 * 4), weight: 185),
                Record(date: .now.addingTimeInterval(-86400 * 2), weight: 195),
                Record(date: .now, weight: 205)
            ]),
            Exercise(name: "Lat Pulldown", warmUpSets: 1...3, workingSets: 3, repRange: 8...11, rest: 120.0...180.0, records: [])
        ]))
    }
}
