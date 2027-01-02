# Eyelink_MRI_BlockRecord — MRI 트리거 및 블록 단위 시선 기록 데모

MRI 스캐너 트리거(데모에서는 `'t'` 키)에 맞춰 2개 블록(블록당 3시행, 시행당 5.5초·자극 4초) 동안 블록 전체 시선을 연속 기록하는 SR-Research 통합 데모입니다.

## 자주 쓰는 예시

```matlab
% SR-ResearchDemos/MRI_BlockRecord 경로의 데모 실행
% MRI 트리거('t' 키) 대기 중에도 시선 기록 유지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(데모 스크립트)* | 블록 시작 드리프트 체크, 트리거 대기, 고정 ITI 자극 제시, 블록 연속 기록 흐름을 시연 | — |

## 주의할 점

- MRI 보어(bore)로 화면 가장자리가 가려질 때 캘리브레이션·검증 타깃이 모두 보이도록 타깃 퍼짐(calibration area)을 축소하는 설정을 포함합니다.
- 선택적 온라인 드리프트 보정(EyeLink 1000 Plus 매뉴얼 3.11.2절 기준) 적용 예제를 함께 제공합니다.

---
<sub>출처: [psychtoolbox.org/docs/SR-ResearchDemos](https://psychtoolbox.org/docs/SR-ResearchDemos) · 확인: 2026-12-24 · 관련: [SR-ResearchDemos](SR-ResearchDemos.md), [EyelinkDoDriftCorrection](EyelinkDoDriftCorrection.md), [Eyelink('StartRecording')](Eyelink-StartRecording.md)</sub>
