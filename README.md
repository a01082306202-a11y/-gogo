# 데일리바디 웹앱

HTML/CSS/JavaScript로 만든 정적 PWA입니다. 운동 기록은 브라우저 `localStorage`에 저장되고 서버로 보내지 않습니다. 서버 동기화는 제공하지 않으므로 다른 브라우저나 기기에서는 기록이 보이지 않습니다.

## 로컬 확인
`index.html`을 브라우저에서 열어 기본 기능을 확인할 수 있습니다. PWA 설치와 오프라인 캐시는 HTTPS 또는 localhost 환경에서 동작합니다. 간단한 로컬 서버에서 확인하려면 저장소 루트에서 `python3 -m http.server 8000`을 실행하고 `http://localhost:8000`을 여세요.

## GitHub Pages 배포
`.github/workflows/pages.yml`은 `app-foundation` 브랜치 변경 시 GitHub Pages로 정적 파일을 배포합니다. 저장소 Settings → Pages에서 Build and deployment source를 **GitHub Actions**로 설정하세요. 성공 후 Actions의 deploy job에 표시된 URL로 접속할 수 있습니다. 공개 전에 privacy.html의 운영자, 문의처, 시행일 자리표시자를 적절한 연락처로 완성하세요.

## 개인정보와 저장 데이터
개인정보 안내는 `privacy.html`에 있습니다. 기록은 이 브라우저의 로컬 저장소에만 저장됩니다. 모든 기록을 지우려면 앱 하단의 삭제 버튼을 사용하세요. 브라우저 캐시를 삭제해도 서비스 워커가 오프라인 앱 파일을 보관할 수 있으며, 운동 기록은 사이트 저장 공간을 지우거나 앱 안의 삭제 버튼으로 별도로 삭제됩니다.

## 화면과 접근성
모바일·데스크톱 반응형 레이아웃, 키보드 조작 가능한 달력, 화면 낭독기용 상태 안내를 포함합니다. 아이콘 원본은 `Branding/dailybody-icon.svg`입니다.
