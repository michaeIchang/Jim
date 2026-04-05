import Foundation
import SwiftData

@Observable
class WorkoutsViewModel {
    private let modelContext: ModelContext

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    func addWorkout(name: String) {
        let workout = Workout(name: name)
        modelContext.insert(workout)
    }
}
