import SwiftUI

struct ExerciseFormView: View {
    @Environment(\.dismiss) private var dismiss

    @State private var name: String
    @FocusState private var nameFocused: Bool
    @State private var warmUpSetsLower: Int
    @State private var warmUpSetsUpper: Int
    @State private var workingSets: Int
    @State private var repRangeLower: Int
    @State private var repRangeUpper: Int
    @State private var restLower: Int
    @State private var restUpper: Int

    private let existing: Exercise?
    let onSave: (Exercise) -> Void

    init(exercise: Exercise? = nil, onSave: @escaping (Exercise) -> Void) {
        self.existing = exercise
        self.onSave = onSave
        _name = State(initialValue: exercise?.name ?? "")
        _warmUpSetsLower = State(initialValue: exercise?.warmUpSets.lowerBound ?? 1)
        _warmUpSetsUpper = State(initialValue: exercise?.warmUpSets.upperBound ?? 3)
        _workingSets = State(initialValue: exercise?.workingSets ?? 3)
        _repRangeLower = State(initialValue: exercise?.repRange.lowerBound ?? 8)
        _repRangeUpper = State(initialValue: exercise?.repRange.upperBound ?? 12)
        _restLower = State(initialValue: exercise.map { Int($0.rest.lowerBound) } ?? 60)
        _restUpper = State(initialValue: exercise.map { Int($0.rest.upperBound) } ?? 120)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Name") {
                    TextField("Exercise Name", text: $name)
                        .focused($nameFocused)
                }
                Section("Sets") {
                    Stepper("Warm-up Sets (lower): \(warmUpSetsLower)", value: $warmUpSetsLower, in: 0...warmUpSetsUpper)
                    Stepper("Warm-up Sets (upper): \(warmUpSetsUpper)", value: $warmUpSetsUpper, in: warmUpSetsLower...20)
                    Stepper("Working Sets: \(workingSets)", value: $workingSets, in: 1...10)
                }
                Section("Reps") {
                    Stepper("Rep Range (lower): \(repRangeLower)", value: $repRangeLower, in: 1...repRangeUpper)
                    Stepper("Rep Range (upper): \(repRangeUpper)", value: $repRangeUpper, in: repRangeLower...50)
                }
                Section("Rest (seconds)") {
                    Stepper("Rest (lower): \(restLower)s", value: $restLower, in: 0...restUpper, step: 15)
                    Stepper("Rest (upper): \(restUpper)s", value: $restUpper, in: restLower...600, step: 15)
                }
            }
            .navigationTitle(existing == nil ? "New Exercise" : "Edit Exercise")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear { nameFocused = true }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button {
                    guard !name.isEmpty else { return }
                    let exercise = Exercise(
                        name: name,
                        warmUpSets: warmUpSetsLower...warmUpSetsUpper,
                        workingSets: workingSets,
                        repRange: repRangeLower...repRangeUpper,
                        rest: TimeInterval(restLower)...TimeInterval(restUpper),
                        records: existing?.records ?? []
                    )
                    onSave(exercise)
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
}

#Preview("New") {
    ExerciseFormView { _ in }
}

#Preview("Edit") {
    ExerciseFormView(exercise: Exercise(
        name: "Leg Press",
        warmUpSets: 2...4,
        workingSets: 3,
        repRange: 6...9,
        rest: 180...240,
        records: []
    )) { _ in }
}

