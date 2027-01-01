import XCTest
@testable import Gogo

final class GogoTests: XCTestCase {
    func testExerciseCatalogHasExpectedMonthlyGoals() {
        XCTAssertEqual(Exercise.all.count, 4)
        XCTAssertEqual(Exercise.all.first(where: { $0.id == "pushup" })?.monthlyGoal, 2_000)
        XCTAssertEqual(Exercise.all.first(where: { $0.id == "situp" })?.monthlyGoal, 1_000)
        XCTAssertEqual(Exercise.all.first(where: { $0.id == "plank" })?.unit, .seconds)
        XCTAssertEqual(Exercise.all.first(where: { $0.id == "squat" })?.unit, .repetitions)
    }

    func testDailyRecordNormalizesDateToStartOfDay() {
        let calendar = Calendar(identifier: .gregorian)
        let date = calendar.date(from: DateComponents(year: 2027, month: 1, day: 12, hour: 18, minute: 30))!
        let record = DailyRecord(date: date, exerciseID: "pushup", amount: 25)

        XCTAssertEqual(record.exerciseID, "pushup")
        XCTAssertEqual(record.amount, 25)
        XCTAssertEqual(calendar.component(.hour, from: record.date), 0)
        XCTAssertEqual(calendar.component(.minute, from: record.date), 0)
    }
}
