import SwiftUI

struct ExerciseView: View {
    @Environment(\.dismiss) private var dismiss
    let exercise: Exercise
    @State private var weight: Double
    @FocusState private var weightFocused: Bool

    init(exercise: Exercise) {
        self.exercise = exercise
        self._weight = State(initialValue: exercise.records.last?.weight ?? 0)
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            LabeledContent("Weight (lbs)") {
                TextField("Weight", value: $weight, format: .number)
                    .multilineTextAlignment(.trailing)
                    .keyboardType(.decimalPad)
                    .focused($weightFocused)
            }
            LabeledContent("Reps", value: "\(exercise.repRange.lowerBound)–\(exercise.repRange.upperBound)")
            LabeledContent("Warm-up Sets", value: "\(exercise.warmUpSets.lowerBound)–\(exercise.warmUpSets.upperBound)")
            LabeledContent("Working Sets", value: exercise.workingSets, format: .number)
            LabeledContent("Rest", value: "\(Int(exercise.rest.lowerBound / 60))–\(Int(exercise.rest.upperBound / 60)) min")
            Spacer()
        }
        .navigationTitle(exercise.name)
        .padding()
        .onAppear { weightFocused = true }
        .toolbar {
            ToolbarItem(placement: .cancellationAction) {
                Button("Cancel") {
                    dismiss()
                }
            }
        }
        .safeAreaInset(edge: .bottom) {
            Button {
                exercise.records.append(Record(date: Date(), weight: weight))
                dismiss()
            } label: {
                Text("Save")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity, minHeight: 44)
            }
            .buttonStyle(.borderedProminent)
            .padding()
        }
    }
}

#Preview {
    NavigationStack {
        ExerciseView(exercise: Exercise(
            name: "Dumbbell Fly",
            warmUpSets: 1...3,
            workingSets: 3,
            repRange: 8...12,
            rest: 60.0...120.0,
            records: [Record(date: Date(), weight: 100.0)]
        ))
    }
}
