import SwiftUI

struct Exercise: Identifiable, Hashable {
    let id = UUID()
    let name: String
    let unit: ExerciseUnit
    let monthlyGoal: Int
}

enum ExerciseUnit: String, Hashable {
    case repetitions = "회"
    case minutes = "분"
}

struct DailyRecord: Identifiable {
    let id = UUID()
    let date: Date
    let exerciseID: UUID
    let amount: Int
}

struct ContentView: View {
    @State private var selectedExerciseIndex = 0

    private let exercises = [
        Exercise(name: "푸쉬업", unit: .repetitions, monthlyGoal: 2_000),
        Exercise(name: "윗몸일으키기", unit: .repetitions, monthlyGoal: 1_000),
        Exercise(name: "플랭크", unit: .minutes, monthlyGoal: 60),
        Exercise(name: "스쿼트", unit: .repetitions, monthlyGoal: 1_500)
    ]

    private let records: [DailyRecord] = []

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {
                    header
                    missionCards
                    exercisePicker
                }
                .padding()
            }
            .navigationTitle("맨몸운동")
            .toolbar {
                NavigationLink(destination: RecordView(exercises: exercises)) {
                    Image(systemName: "plus")
                }
            }
        }
    }

    private var header: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("YOUR MONTHLY MISSION")
                .font(.caption.bold())
                .foregroundStyle(.secondary)

            Text(exercises[selectedExerciseIndex].name)
                .font(.title2.bold())

            Text("2027년 1월 · 하루 목표 66개")
                .foregroundStyle(.secondary)
        }
    }

    private var missionCards: some View {
        HStack(spacing: 12) {
            StatCard(title: "완료한 날짜", value: "0")
            StatCard(title: "누적 푸쉬업", value: "0")
            StatCard(title: "목표까지 남은 개수", value: "2,000")
        }
    }

    private var exercisePicker: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("운동 선택")
                .font(.headline)

            ForEach(exercises.indices, id: \.self) { index in
                Button {
                    selectedExerciseIndex = index
                } label: {
                    HStack {
                        Text(exercises[index].name)
                        Spacer()
                        Text("0 / \(exercises[index].monthlyGoal)\(exercises[index].unit.rawValue)")
                            .foregroundStyle(.secondary)
                        if index == selectedExerciseIndex {
                            Image(systemName: "checkmark.circle.fill")
                        }
                    }
                    .padding()
                    .background(.thinMaterial)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.plain)
            }

            Text("챌린지 진행률")
                .font(.headline)
            ProgressView(value: 0)
        }
    }
}

struct StatCard: View {
    let title: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(value)
                .font(.title3.bold())
            Text(title)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}
