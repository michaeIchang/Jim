import Foundation
import SwiftData

@Model
class Exercise {
    var workout: Workout?
    var name: String
    var warmUpSetsLower: Int
    var warmUpSetsUpper: Int
    var workingSets: Int
    var repRangeLower: Int
    var repRangeUpper: Int
    var restLower: TimeInterval
    var restUpper: TimeInterval
    @Relationship(deleteRule: .cascade, inverse: \Record.exercise)
    var records: [Record]

    var warmUpSets: ClosedRange<Int> { warmUpSetsLower...warmUpSetsUpper }
    var repRange: ClosedRange<Int> { repRangeLower...repRangeUpper }
    var rest: ClosedRange<TimeInterval> { restLower...restUpper }

    init(
        name: String,
        warmUpSets: ClosedRange<Int>,
        workingSets: Int,
        repRange: ClosedRange<Int>,
        rest: ClosedRange<TimeInterval>,
        records: [Record]
    ) {
        self.name = name
        self.warmUpSetsLower = warmUpSets.lowerBound
        self.warmUpSetsUpper = warmUpSets.upperBound
        self.workingSets = workingSets
        self.repRangeLower = repRange.lowerBound
        self.repRangeUpper = repRange.upperBound
        self.restLower = rest.lowerBound
        self.restUpper = rest.upperBound
        self.records = records
    }
}
