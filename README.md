# 맨몸운동 챌린지

SwiftUI / SwiftData 기반의 iOS 앱 소스와 Xcode 프로젝트입니다.

## 기능
- 운동별 월간 목표, 일일 평균 목표, 완료 날짜, 누적량 및 진행률
- 푸쉬업, 윗몸일으키기, 플랭크(초), 스쿼트 기본 챌린지
- 달력 월 이동 및 운동별 날짜 기록 표시
- 하루에 한 종목 또는 여러 종목 기록
- 기존 기록 불러오기, 수량 수정, 선택 해제 후 삭제
- SwiftData 로컬 영구 저장

## 로컬 빌드·실행
1. Mac에서 Xcode 15 이상으로 `BodyweightChallenge.xcodeproj`를 엽니다.
2. `Gogo` scheme과 iOS 17 이상 시뮬레이터를 선택합니다.
3. Run으로 앱을 실행하고 Product → Test로 `GogoTests`를 실행합니다.
4. 실제 기기 실행 시 Xcode의 Signing & Capabilities에서 본인 Apple 개발팀을 선택하고 Bundle Identifier를 고유한 값으로 설정합니다.

## 자동 검증
`.github/workflows/ios.yml`은 GitHub Actions의 macOS runner에서 iOS 기기용 서명 없는 빌드와 iPhone 16 시뮬레이터 테스트를 실행합니다. 테스트에는 운동 기록 모델의 메모리 내 SwiftData 생성·조회·수정·삭제 검증이 포함됩니다.

코드 변경은 자동 빌드 설정을 제공하지만 실제 App Store 배포, 인증서/프로비저닝 설정 및 실제 iPhone 검증은 Xcode와 개발자 계정에서 별도로 진행해야 합니다.
