# GratingDemo — 정지 사인파 격자 표시 기본 데모

> 📘 원문 번역본: [GratingDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/GratingDemo.md)

가우시안 마스크가 적용된 정지 사인파 격자(grating) 자극을 화면에 그리는 가장 기본적인 데모입니다.

## 자주 쓰는 예시

```matlab
GratingDemo;  % 화면 중앙에 정지한 가우시안 가보 형태 격자 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 실행하는 데모 함수 | — |

## 주의할 점

- 격자 기울기(`tiltInDegrees`), 주기(`pixelsPerPeriod`), 마스크 크기(`periodsCoveredByOneStandardDeviation`), 격자 폭(`widthOfGrid`) 등은 소스 코드 상단 변수를 수정해 바꿉니다.
- 움직이는(drifting) 격자 애니메이션 예제는 `DriftDemo`, `DriftDemo2`, `DriftDemo3`, `DriftWaitDemo`를 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/GratingDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GratingDemo](https://psychtoolbox.org/docs/GratingDemo) · 확인: 2026-12-26 · 관련: [DriftDemo](DriftDemo.md), [DriftDemo2](DriftDemo2.md), [DriftDemo3](DriftDemo3.md), [DriftWaitDemo](DriftWaitDemo.md)</sub>
