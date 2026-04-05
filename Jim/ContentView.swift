import SwiftData
import SwiftUI

struct ContentView: View {
    var body: some View {
        WorkoutsView()
    }
}

#Preview {
    ContentView()
        .modelContainer(for: Workout.self, inMemory: true)
}
