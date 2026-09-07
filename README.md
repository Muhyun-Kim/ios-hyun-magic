# HyunMagic

카메라로 트럼프 카드를 인식해 마술 트릭을 보조하는 iOS 앱.

## 기술 스택

- Swift / SwiftUI
- Vision + Core ML (카드 인식)
- AVFoundation (카메라 캡처)

## 실행 방법

1. `HyunMagic.xcodeproj` 열기
2. `Signing & Capabilities`에서 Team 선택
3. Run Destination 선택 후 `Cmd + R`

## 프로젝트 구조

```
HyunMagic/
├── HyunMagicApp.swift
├── ContentView.swift
└── Assets.xcassets
```

확장 예정 구조:

```
Views/ ViewModels/ Models/ Network/ Services/ Resources/
```

## 로드맵

- [ ] 카메라 프리뷰
- [ ] 카드 인식 (코너 크롭 + 분류 모델)
- [ ] 마술 트릭 UI/UX
- [ ] 외부 API 연동 (필요 시)
