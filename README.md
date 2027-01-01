# 맨몸운동 챌린지

SwiftUI / SwiftData 기반의 iOS 앱 소스입니다.

## 구현된 기능
- 운동별 월간 목표와 진행률, 완료한 날짜, 누적량 및 남은 목표
- 푸쉬업, 윗몸일으키기, 플랭크(초), 스쿼트 기본 운동
- 달력 월 이동 및 운동별 날짜 기록 표시
- 하루에 단일 또는 복수 운동 선택 후 기록
- 기존 기록 불러오기, 수량 수정, 선택 해제 후 삭제
- SwiftData 로컬 영구 저장

## 실행 환경 및 방법
- Xcode 15 이상, iOS 17 이상 필요
- Xcode에서 새 iOS App 프로젝트를 만들고 SwiftUI/Swift를 선택합니다.
- `GogoApp.swift`, `ContentView.swift`, `Exercise.swift`, `RecordView.swift` 파일을 프로젝트에 추가합니다.
- Xcode 프로젝트의 iOS Deployment Target을 17.0 이상으로 설정한 뒤 시뮬레이터나 iPhone에서 실행합니다.

이 저장소 변경만으로 앱을 빌드하거나 App Store에 배포하지는 않습니다. 빌드 및 기기 설치는 Xcode가 설치된 Mac에서 해야 합니다.
