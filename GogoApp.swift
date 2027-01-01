import SwiftUI
import SwiftData

@main
struct GogoApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: DailyRecord.self)
    }
}
