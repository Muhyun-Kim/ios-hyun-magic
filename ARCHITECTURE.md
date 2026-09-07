# ARCHITECTURE.md

HyunMagic의 아키텍처와 기술 설계를 다룹니다.
무엇을 만드는지는 [specs/](./specs) 참고, UI/UX는 [Design.md](./Design.md) 참고.

## 아키텍처

레이어별 책임:

- **Views**: SwiftUI 화면, 사용자 입력/출력만 담당
- **ViewModels**: 화면 상태 관리, Service 호출 및 결과 가공
- **Services**: 카메라 캡처, 카드 인식, 애니메이션 등 트릭별 핵심 로직
- **Models**: 앱 내부에서 쓰는 데이터 구조 (예: Card, Trick)
- **Network**: 외부 API 클라이언트, DTO (추후 필요 시)

디렉토리 구조:

```
Views/
ViewModels/
Models/
Network/
Services/
Resources/
Extensions/
```

## 트릭별 구현 원칙

- 각 트릭은 해당 사양(`specs/tricks/`)에서 요구하는 기술만 사용한다 — 모든 트릭이 카메라를 쓰는 건 아님
- 예: `01-card-select-reveal`은 카메라 없이 순수 UI/애니메이션으로 구현
- 카메라·인식 기반 트릭이 추가되면 아래 "카메라 / 카드 인식" 섹션을 따르고, 해당 트릭의 spec에 필요한 기술을 명시할 것

## 카메라 / 카드 인식 (일부 트릭에서 사용 예정)

추후 카메라로 실제 카드를 인식하는 트릭을 추가할 계획이 있음. 해당 트릭 구현 시 아래 방향을 따른다.

- 카메라 캡처: AVFoundation (`AVCaptureVideoDataOutput`)
- 카드 인식: Vision + Core ML — 방식 미정 (코너 심볼 크롭 후 분류 vs 카드 전체 이미지 분류), 구현 전 먼저 제안하고 진행
- 인식 로직은 `Services/`에 독립된 모듈로 구현해서, 카메라를 쓰지 않는 다른 트릭에 영향 없도록 분리

## 외부 API 연동 설계 (추후)

- API 클라이언트는 `Network/APIClient.swift`에 위치, `URLSession` + `async/await` 사용
- API 응답은 DTO(Codable)로 받고 `Models/`의 내부 모델로 변환해서 사용 (API 스펙 변경이 내부 로직에 영향 없도록)
- API 키 등 민감 정보는 `.xcconfig` + `.gitignore`로 관리, 코드에 하드코딩 금지

## 다국어 / 로컬라이제이션

- **문자열 리소스**: Xcode String Catalog (`.xcstrings`) 사용 — `ko`, `ja`, `en` 3개 언어 관리
- **언어 저장**: `UserDefaults` — 키 `app_language`, 값 `"ko"` / `"ja"` / `"en"`
  - 저장값 없을 때 기기 언어(`Locale.current`)에서 자동 감지. `ko` → 한국어, `ja` → 일본어, 그 외 → 영어
- **앱 전체 적용**: `@main App`에서 `@AppStorage("app_language")`로 언어 코드를 읽어 `.environment(\.locale, Locale(identifier: langCode))`로 주입
- **언어 변경**: 설정 화면에서 선택 → `UserDefaults` 갱신 → SwiftUI 환경이 자동 업데이트되어 즉시 반영 (앱 재시작 불필요)
- **관리 위치**: `Services/AppSettingsService.swift` — 언어 코드 읽기/쓰기 담당. View는 `@AppStorage` 또는 Service를 통해 접근

## 열린 설계 결정 사항

- [ ] 카메라 기반 트릭에서 카드 인식 방식: 코너 크롭 vs 전체 이미지 분류
- [ ] 학습 데이터셋 확보 방법 (자체 촬영 vs 공개 데이터셋)
- [ ] 오프라인 전용 vs 서버 인식(API) 병행 여부
