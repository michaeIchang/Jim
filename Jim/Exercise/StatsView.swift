import Charts
import SwiftUI

struct StatsView: View {
    let exercise: Exercise

    @Environment(\.dismiss) private var dismiss
    @State private var selectedDate: Date?

    private var sortedRecords: [Record] {
        exercise.records.sorted { $0.date < $1.date }
    }

    private var selectedRecord: Record? {
        guard let selectedDate else { return nil }
        return sortedRecords.min(by: {
            abs($0.date.timeIntervalSince(selectedDate)) < abs($1.date.timeIntervalSince(selectedDate))
        })
    }

    var body: some View {
        Chart(sortedRecords) { record in
            LineMark(
                x: .value("Date", record.date),
                y: .value("Weight (lbs)", record.weight)
            )
            PointMark(
                x: .value("Date", record.date),
                y: .value("Weight (lbs)", record.weight)
            )
            .annotation(position: .top) {
                if let selected = selectedRecord, selected.id == record.id {
                    VStack(spacing: 2) {
                        Text(record.weight, format: .number)
                            .fontWeight(.semibold)
                        Text(record.date, format: .dateTime.month().day())
                            .foregroundStyle(.secondary)
                    }
                    .font(.caption)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 4)
                    .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 6))
                }
            }
        }
        .chartXAxis {
            AxisMarks(values: .stride(by: .day)) {
                AxisGridLine()
                AxisValueLabel(format: .dateTime.month().day())
            }
        }
        .chartXAxisLabel("Date", alignment: .center)
        .chartYAxisLabel("Weight (lbs)", alignment: .center)
        .chartXSelection(value: $selectedDate)
        .padding()
        .navigationTitle(exercise.name)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Close") { dismiss() }
            }
        }
    }
}

#Preview("With Records") {
    let exercise = Exercise(
        name: "Leg Press",
        warmUpSets: 2...4,
        workingSets: 3,
        repRange: 6...9,
        rest: 180...240,
        records: [
            Record(date: .now.addingTimeInterval(-86400 * 6), weight: 185),
            Record(date: .now.addingTimeInterval(-86400 * 4), weight: 195),
            Record(date: .now.addingTimeInterval(-86400 * 2), weight: 195),
            Record(date: .now, weight: 205),
        ]
    )
    return NavigationStack {
        StatsView(exercise: exercise)
    }
}
#Preview("Empty") {
    let exercise = Exercise(
        name: "Leg Press",
        warmUpSets: 2...4,
        workingSets: 3,
        repRange: 6...9,
        rest: 180...240,
        records: []
    )
    return NavigationStack {
        StatsView(exercise: exercise)
    }
}
