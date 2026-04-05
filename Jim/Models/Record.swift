import Foundation
import SwiftData

@Model
class Record {
    var exercise: Exercise?
    var date: Date
    var weight: Double

    init(date: Date, weight: Double) {
        self.date = date
        self.weight = weight
    }
}
