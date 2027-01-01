import XCTest
import SwiftData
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
        var components = DateComponents()
        components.calendar = Calendar(identifier: .gregorian)
        components.year = 2027
        components.month = 1
        components.day = 12
        components.hour = 18
        components.minute = 30
        let inputDate = components.date!
        let record = DailyRecord(date: inputDate, exerciseID: "pushup", amount: 25)

        XCTAssertEqual(record.exerciseID, "pushup")
        XCTAssertEqual(record.amount, 25)
        XCTAssertEqual(Calendar.current.component(.hour, from: record.date), 0)
        XCTAssertEqual(Calendar.current.component(.minute, from: record.date), 0)
    }

    func testSwiftDataCanCreateFetchUpdateAndDeleteExerciseRecord() throws {
        let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: DailyRecord.self, configurations: configuration)
        let context = ModelContext(container)
        let record = DailyRecord(date: .now, exerciseID: "pushup", amount: 20)

        context.insert(record)
        try context.save()
        var fetched = try context.fetch(FetchDescriptor<DailyRecord>())
        XCTAssertEqual(fetched.count, 1)
        XCTAssertEqual(fetched.first?.amount, 20)

        fetched[0].amount = 35
        try context.save()
        fetched = try context.fetch(FetchDescriptor<DailyRecord>())
        XCTAssertEqual(fetched.first?.amount, 35)

        context.delete(fetched[0])
        try context.save()
        XCTAssertTrue(try context.fetch(FetchDescriptor<DailyRecord>()).isEmpty)
    }
}
