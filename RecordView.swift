import SwiftUI
import SwiftData

struct RecordView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @Query private var allRecords: [DailyRecord]

    let date: Date
    @State private var selectedIDs: Set<String> = []
    @State private var amounts: [String: Int] = [:]
    @State private var loaded = false

    private var dateRecords: [DailyRecord] {
        allRecords.filter { Calendar.current.isDate($0.date, inSameDayAs: date) }
    }

    var body: some View {
        Form {
            Section { LabeledContent("날짜", value: date.formatted(date: .complete, time: .omitted)) }
            Section("하나 또는 여러 운동을 선택") {
                ForEach(Exercise.all) { exercise in
                    VStack(alignment: .leading) {
                        Toggle(exercise.name, isOn: toggle(for: exercise))
                        if selectedIDs.contains(exercise.id) {
                            HStack {
                                Text("수량")
                                Spacer()
                                TextField("기록량", value: amount(for: exercise), format: .number)
                                    .keyboardType(.numberPad).multilineTextAlignment(.trailing).frame(width: 100)
                                Text(exercise.unit.rawValue).foregroundStyle(.secondary)
                            }
                        }
                    }
                }
            }
            Section {
                Button("선택한 운동 저장", action: save)
                    .frame(maxWidth: .infinity)
                    .disabled(selectedIDs.isEmpty || selectedIDs.contains { amounts[$0, default: 0] <= 0 })
            } footer: {
                Text("이 날짜의 기존 기록은 불러와 수정할 수 있습니다. 선택을 해제하고 저장하면 해당 종목 기록이 삭제됩니다.")
            }
        }
        .navigationTitle("운동 기록")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar { ToolbarItem(placement: .topBarLeading) { Button("닫기") { dismiss() } } }
        .onAppear(perform: loadExisting)
    }

    private func toggle(for exercise: Exercise) -> Binding<Bool> {
        Binding(get: { selectedIDs.contains(exercise.id) }, set: { selected in
            if selected {
                selectedIDs.insert(exercise.id)
                if amounts[exercise.id] == nil { amounts[exercise.id] = 1 }
            } else { selectedIDs.remove(exercise.id) }
        })
    }

    private func amount(for exercise: Exercise) -> Binding<Int> {
        Binding(get: { amounts[exercise.id, default: 0] }, set: { amounts[exercise.id] = max(0, $0) })
    }

    private func loadExisting() {
        guard !loaded else { return }
        loaded = true
        for record in dateRecords {
            selectedIDs.insert(record.exerciseID)
            amounts[record.exerciseID] = record.amount
        }
    }

    private func save() {
        for exercise in Exercise.all {
            let existing = dateRecords.filter { $0.exerciseID == exercise.id }
            if selectedIDs.contains(exercise.id) {
                let value = amounts[exercise.id, default: 0]
                guard value > 0 else { continue }
                if let record = existing.first {
                    record.amount = value
                    for duplicate in existing.dropFirst() { modelContext.delete(duplicate) }
                } else {
                    modelContext.insert(DailyRecord(date: date, exerciseID: exercise.id, amount: value))
                }
            } else {
                for record in existing { modelContext.delete(record) }
            }
        }
        do {
            try modelContext.save()
            dismiss()
        } catch {
            // 저장 실패 시 화면을 유지해 사용자가 다시 저장할 수 있도록 합니다.
        }
    }
}
