import Foundation
import SwiftData

enum ExerciseUnit: String {
    case repetitions = "회"
    case seconds = "초"
}

struct Exercise: Identifiable, Hashable {
    let id: String
    let name: String
    let unit: ExerciseUnit
    let monthlyGoal: Int

    static let all: [Exercise] = [
        .init(id: "pushup", name: "푸쉬업", unit: .repetitions, monthlyGoal: 2_000),
        .init(id: "situp", name: "윗몸일으키기", unit: .repetitions, monthlyGoal: 1_000),
        .init(id: "plank", name: "플랭크", unit: .seconds, monthlyGoal: 3_600),
        .init(id: "squat", name: "스쿼트", unit: .repetitions, monthlyGoal: 1_500)
    ]
}

@Model
final class DailyRecord {
    var id: UUID
    var date: Date
    var exerciseID: String
    var amount: Int

    init(date: Date, exerciseID: String, amount: Int) {
        self.id = UUID()
        self.date = Calendar.current.startOfDay(for: date)
        self.exerciseID = exerciseID
        self.amount = amount
    }
}
