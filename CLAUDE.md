# CLAUDE.md

Claude Code가 이 저장소에서 작업할 때 참고하는 컨텍스트입니다.

## 프로젝트

HyunMagic — 모바일로 할 수 있는 여러 마술을 모아둔 iOS 네이티브 앱 (Swift/SwiftUI).
Android 계획 없음.

Bundle ID: `com.muhyunkim.HyunMagic`

## 설계 문서

- **[specs/COMMON.md](./specs/COMMON.md)**: 공통 사양 — 앱 전체 컨셉, 네비게이션 흐름, 트릭 추가 규칙
- **[specs/tricks/](./specs/tricks)**: 마술 트릭별 개별 사양 (화면 구성, 진행 흐름). 새 트릭 추가 시 이 폴더에 번호를 매긴 문서 추가
- **[ARCHITECTURE.md](./ARCHITECTURE.md)**: 어떻게 만드는지 — 아키텍처, 카드 인식 파이프라인 등 기술 설계
- **[Design.md](./Design.md)**: 어떻게 보이는지 — 색상, 타이포그래피, 컴포넌트, 인터랙션 규칙

새 기능 구현 전 `specs/`로 범위를 확인하고, ARCHITECTURE.md/Design.md로 방식을 확인할 것.
문서와 다르게 구현해야 하면 해당 문서를 먼저 업데이트하고 코드를 진행할 것.

## 빌드

```
xcodebuild -project HyunMagic.xcodeproj -scheme HyunMagic -sdk iphonesimulator build
```

## 규칙

- 새 기능은 View / ViewModel / Service로 역할 분리 (ARCHITECTURE.md 참고)
- `specs/`에 없는 기능을 임의로 추가하지 말 것 — 필요하면 먼저 관련 spec 문서에 제안
- 새 마술 트릭을 추가할 땐 `specs/tricks/`에 사양 문서부터 작성
- UI 작업 시 Design.md의 색상/타이포그래피/컴포넌트 규칙을 따를 것 (미정 항목이면 먼저 제안)
- API 키, 인증 정보는 코드에 하드코딩 금지 (`.xcconfig` + `.gitignore` 사용)
- UI에 표시되는 문자열은 반드시 String Catalog(`.xcstrings`)를 통해 로컬라이즈할 것 — 한국어/일본어/영어 3개 언어 필수. 문자열 하드코딩 금지
- 아키텍처나 디자인을 크게 바꾸는 변경은 해당 문서 업데이트 먼저, 코드는 그다음
- 커밋 전 빌드 성공 확인
