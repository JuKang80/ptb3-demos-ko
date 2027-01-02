# EyelinkBasicLegacy — 사용 중단(deprecated) EyeLink 레거시 폴더

더 이상 권장되지 않는 구형 EyeLink 함수를 경고 안내용으로 보존해 둔 `EyelinkBasic` 하위 폴더입니다.

## 자주 쓰는 예시

```matlab
% 신규 실험에서는 레거시 함수 대신 표준 EyelinkBasic 함수를 사용합니다.
el = EyelinkInitDefaults(window);
EyelinkDoTrackerSetup(el);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(폴더 개요)* | `EyelinkLegacyDoTrackerSetup` 등 사용 중단(deprecated)된 구형 함수 모음 | — |

## 주의할 점

- 신규 실험 코드에서는 `EyelinkBasicLegacy`의 함수를 호출하지 말고 `EyelinkBasic`의 표준 함수를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/EyelinkBasic](https://psychtoolbox.org/docs/EyelinkBasic) · 확인: 2026-12-26 · 관련: [EyelinkBasic](EyelinkBasic.md), [EyelinkLegacyDoTrackerSetup](EyelinkLegacyDoTrackerSetup.md), [EyelinkDoTrackerSetup](EyelinkDoTrackerSetup.md)</sub>
