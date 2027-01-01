import SwiftUI
import SwiftData

struct ContentView: View {
    @Query(sort: \DailyRecord.date, order: .reverse) private var records: [DailyRecord]
    @State private var selectedExerciseID = Exercise.all[0].id
    @State private var displayedMonth = Calendar.current.startOfMonth(for: .now)
    @State private var recordDate: Date?

    private let calendar = Calendar.current
    private var exercise: Exercise { Exercise.all.first { $0.id == selectedExerciseID } ?? Exercise.all[0] }
    private var thisMonthRecords: [DailyRecord] {
        records.filter { calendar.isDate($0.date, equalTo: displayedMonth, toGranularity: .month) && $0.exerciseID == selectedExerciseID }
    }
    private var total: Int { thisMonthRecords.reduce(0) { $0 + $1.amount } }
    private var completedDays: Int { Set(thisMonthRecords.map { calendar.startOfDay(for: $0.date) }).count }
    private var remaining: Int { max(0, exercise.monthlyGoal - total) }
    private var progress: Double { min(1, Double(total) / Double(exercise.monthlyGoal)) }
    private var dailyGoal: Int {
        let count = calendar.range(of: .day, in: .month, for: displayedMonth)?.count ?? 30
        return Int(ceil(Double(exercise.monthlyGoal) / Double(count)))
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("YOUR MONTHLY MISSION")
                        .font(.caption.bold()).tracking(1.5).foregroundStyle(.secondary)
                    Text("\(exercise.monthlyGoal.formatted()) \(exercise.name.uppercased())")
                        .font(.largeTitle.bold()).minimumScaleFactor(0.7).lineLimit(1)
                    Text("\(displayedMonth.formatted(.dateTime.year().month())) · 하루 목표 \(dailyGoal)\(exercise.unit.rawValue)")
                        .foregroundStyle(.secondary)
                    exercisePicker
                    HStack(spacing: 10) {
                        StatCard(title: "완료한 날짜", value: "\(completedDays)일")
                        StatCard(title: "누적 기록", value: "\(total.formatted())\(exercise.unit.rawValue)")
                        StatCard(title: "목표까지 남음", value: "\(remaining.formatted())\(exercise.unit.rawValue)")
                    }
                    VStack(alignment: .leading, spacing: 10) {
                        HStack {
                            Text("챌린지 진행률").font(.headline)
                            Spacer()
                            Text("\(Int(progress * 100))%").font(.headline).foregroundStyle(.green)
                        }
                        ProgressView(value: progress).tint(.green)
                    }
                    .padding().background(.background).clipShape(RoundedRectangle(cornerRadius: 16))
                    calendarView
                }
                .padding()
            }
            .background(Color(uiColor: .systemGroupedBackground))
            .navigationTitle("맨몸운동")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button { recordDate = .now } label: { Image(systemName: "plus.circle.fill") }
                        .accessibilityLabel("운동 기록 추가")
                }
            }
            .sheet(item: Binding(get: { recordDate.map(DateSelection.init) }, set: { recordDate = $0?.date })) { selection in
                NavigationStack { RecordView(date: selection.date) }
                    .presentationDetents([.medium, .large])
            }
        }
    }

    private var exercisePicker: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack {
                ForEach(Exercise.all) { item in
                    Button(item.name) { selectedExerciseID = item.id }
                        .font(.subheadline.bold())
                        .padding(.horizontal, 14).padding(.vertical, 9)
                        .background(selectedExerciseID == item.id ? Color.green : Color(uiColor: .secondarySystemGroupedBackground))
                        .foregroundStyle(selectedExerciseID == item.id ? .white : .primary)
                        .clipShape(Capsule())
                }
            }
        }
    }

    private var calendarView: some View {
        VStack(spacing: 14) {
            HStack {
                Button { shiftMonth(-1) } label: { Image(systemName: "chevron.left") }
                Spacer()
                Text(displayedMonth.formatted(.dateTime.year().month())).font(.headline)
                Spacer()
                Button { shiftMonth(1) } label: { Image(systemName: "chevron.right") }
            }
            HStack {
                ForEach(["일", "월", "화", "수", "목", "금", "토"], id: \.self) {
                    Text($0).font(.caption).foregroundStyle(.secondary).frame(maxWidth: .infinity)
                }
            }
            LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 7), spacing: 7) {
                ForEach(Array(days.enumerated()), id: \.offset) { _, day in
                    if let day {
                        let done = thisMonthRecords.contains { calendar.isDate($0.date, inSameDayAs: day) }
                        Button { recordDate = day } label: {
                            VStack(spacing: 4) {
                                Text(day.formatted(.dateTime.day()))
                                Circle().fill(done ? Color.green : .clear).frame(width: 5, height: 5)
                            }
                            .frame(maxWidth: .infinity).frame(height: 40)
                            .background(calendar.isDateInToday(day) ? Color.green.opacity(0.12) : .clear)
                            .clipShape(RoundedRectangle(cornerRadius: 9))
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel(day.formatted(date: .complete, time: .omitted) + (done ? " 운동 기록 있음" : " 기록 추가"))
                    } else { Color.clear.frame(height: 40) }
                }
            }
            Text("날짜를 눌러 기록을 추가하거나 수정하세요.")
                .font(.caption).foregroundStyle(.secondary).frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding().background(.background).clipShape(RoundedRectangle(cornerRadius: 16))
    }

    private var days: [Date?] {
        guard let interval = calendar.dateInterval(of: .month, for: displayedMonth),
              let range = calendar.range(of: .day, in: .month, for: displayedMonth) else { return [] }
        let offset = calendar.component(.weekday, from: interval.start) - 1
        let dates = range.compactMap { calendar.date(byAdding: .day, value: $0 - 1, to: interval.start) }
        return Array(repeating: nil, count: offset) + dates.map(Optional.some)
    }

    private func shiftMonth(_ amount: Int) {
        if let date = calendar.date(byAdding: .month, value: amount, to: displayedMonth) {
            displayedMonth = calendar.startOfMonth(for: date)
        }
    }
}

private struct DateSelection: Identifiable {
    let date: Date
    var id: Date { date }
    init(_ date: Date) { self.date = date }
}

private struct StatCard: View {
    let title: String
    let value: String
    var body: some View {
        VStack(alignment: .leading, spacing: 7) {
            Text(value).font(.headline).lineLimit(1).minimumScaleFactor(0.7)
            Text(title).font(.caption2).foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading).padding(11)
        .background(Color(uiColor: .secondarySystemGroupedBackground)).clipShape(RoundedRectangle(cornerRadius: 13))
    }
}

private extension Calendar {
    func startOfMonth(for date: Date) -> Date { dateInterval(of: .month, for: date)?.start ?? startOfDay(for: date) }
}
