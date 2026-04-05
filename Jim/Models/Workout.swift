import Foundation
import SwiftData

@Model
class Workout {
    var name: String
    @Relationship(deleteRule: .cascade, inverse: \Exercise.workout)
    var exercises: [Exercise]

    init(name: String, exercises: [Exercise] = []) {
        self.name = name
        self.exercises = exercises
    }
}
