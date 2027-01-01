import SwiftUI

struct RecordView: View {
    let exercises: [Exercise]
    @State private var selectedIDs: Set<UUID> = []
    @State private var amounts: [UUID: Int] = [:]
    @State private var selectedDate = Date()

    var body: some View {
        Form {
            DatePicker("날짜", selection: $selectedDate, displayedComponents: .date)

            Section("운동 선택") {
                ForEach(exercises) { exercise in
                    HStack {
                        Toggle(isOn: Binding(
                            get: { selectedIDs.contains(exercise.id) },
                            set: { isSelected in
                                if isSelected {
                                    selectedIDs.insert(exercise.id)
                                    amounts[exercise.id] = 0
                                } else {
                                    selectedIDs.remove(exercise.id)
                                    amounts[exercise.id] = nil
                                }
                            }
                        )) {
                            Text(exercise.name)
                        }

                        if selectedIDs.contains(exercise.id) {
                            Spacer()
                            Stepper("\(amounts[exercise.id, default: 0])\(exercise.unit.rawValue)", value: Binding(
                                get: { amounts[exercise.id, default: 0] },
                                set: { amounts[exercise.id] = $0 }
                            ), in: 0...100_000)
                        }
                    }
                }
            }

            Section {
                Button("선택한 운동 기록하기") {
                    // 다음 단계에서 영구 저장과 캘린더 연동을 추가합니다.
                }
                .disabled(selectedIDs.isEmpty)
            }
        }
        .navigationTitle("운동 기록")
    }
}
