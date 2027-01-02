# EyelinkInitDefaults — EyeLink 기본값·제어 코드 구조체 생성

> 📘 원문 번역본: [EyelinkInitDefaults — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyelinkInitDefaults.md)

캘리브레이션 색상, 비프음, 키 코드, 눈 인덱스(`LEFT_EYE`, `RIGHT_EYE`) 등 EyeLink 기본 설정 구조체 `el`을 생성합니다.

## 자주 쓰는 예시

```matlab
el = EyelinkInitDefaults(window);
el.backgroundcolour = GrayIndex(window);
EyelinkUpdateDefaults(el);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `window` | 자극을 표시할 PTB `windowPtr` (지정 시 화면 픽셀 좌표를 트래커에 전송) | 창 지정 없이 기본 구조체만 생성 |
| `el` *(반환)* | 기본값과 제어 코드 상수가 채워진 EyeLink 구조체 | — |

## 주의할 점

- 이 구조체의 필드는 M 파일 기반 `EyelinkDoTrackerSetup`과 `EyelinkDoDriftCorrection`에서 주로 사용됩니다.
- 반환된 `el`의 배경색·타깃색·비프음 설정 등을 수정했다면 `EyelinkUpdateDefaults(el)`을 호출해 콜백 함수에 반영해야 합니다.

---
<sub>출처: [psychtoolbox.org/docs/EyelinkInitDefaults](https://psychtoolbox.org/docs/EyelinkInitDefaults) · 확인: 2026-12-23 · 관련: [EyelinkUpdateDefaults](EyelinkUpdateDefaults.md), [EyelinkDoTrackerSetup](EyelinkDoTrackerSetup.md), [EyelinkDoDriftCorrection](EyelinkDoDriftCorrection.md), [EyelinkInit](EyelinkInit.md)</sub>
