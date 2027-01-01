# 데일리바디

SwiftUI / SwiftData 기반의 iOS 맨몸운동 챌린지 앱입니다.

## 포함 기능
- 운동별 월간 목표, 일일 평균 목표, 완료 날짜, 누적량 및 진행률
- 푸쉬업, 윗몸일으키기, 플랭크(초), 스쿼트
- 달력 월 이동 및 운동별 날짜 기록 표시
- 하루에 한 종목 또는 여러 종목 기록
- 기존 기록 불러오기, 수량 수정, 선택 해제 후 삭제
- SwiftData 로컬 영구 저장

## 브랜드 자산
- 앱 표시 이름: 데일리바디
- `Branding/dailybody-icon.svg`는 아이콘 디자인 원본입니다. Xcode AppIcon에는 App Store 요구사항에 맞는 1024×1024 PNG를 만들어 추가해야 합니다. 현재 SVG는 App Store 업로드용 아이콘으로 바로 사용할 수 없습니다.
- `AppStore/metadata-ko.md`: 한국어 스토어 설명 초안
- `AppStore/privacy-policy-draft-ko.md`: 실제 운영자 정보가 필요한 개인정보 안내 초안

## 로컬 빌드·실행
1. Mac에서 Xcode 15 이상으로 `BodyweightChallenge.xcodeproj`를 엽니다.
2. `Gogo` scheme과 iOS 17 이상 시뮬레이터를 선택합니다.
3. Run으로 앱을 실행하고 Product → Test로 `GogoTests`를 실행합니다.
4. 실제 기기 실행 시 Signing & Capabilities에서 본인 Apple 개발팀을 선택하고 고유한 Bundle Identifier를 설정합니다.

## 자동 검증
`.github/workflows/ios.yml`은 GitHub Actions macOS runner에서 iOS 기기용 서명 없는 빌드와 시뮬레이터 테스트를 실행합니다. App Store 배포, 인증서/프로비저닝 설정, 실제 iPhone 검증은 Xcode와 개발자 계정에서 별도로 진행해야 합니다.
