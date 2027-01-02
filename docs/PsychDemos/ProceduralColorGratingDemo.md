# ProceduralColorGratingDemo — 절차적 셰이더 이색(Color) 격자 데모

> 📘 원문 번역본: [ProceduralColorGratingDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ProceduralColorGratingDemo.md)

두 개의 색 소스를 사용하는 절차적 색 격자(procedural color grating) 셰이더 자극 데모입니다. 표준 PTB 격자 셰이더로 만들기 어려운 반대색(opponent) 채널 자극을 사인파·구형파 격자와 방사형 Aperture 형태로 실시간 생성합니다.

## 자주 쓰는 예시

```matlab
ProceduralColorGratingDemo;                                         % 기본 빨강-초록 격자(회색 배경) 실행
ProceduralColorGratingDemo([1 0 0 1], [0 0 1 1], [0.5 0.5 0.5 1]);  % 빨강-파랑 색 격자 지정 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `color1` | 격자의 첫 번째 색상 RGBA 벡터 | `[1 0 0 1]` (빨강) |
| `color2` | 격자의 두 번째 색상 RGBA 벡터 | `[0 1 0 1]` (초록) |
| `baseColor` | 대비에 따라 `color1`과 `color2`가 블렌딩되는 기준 색 RGBA 벡터(보통 PTB 배경색) | `[0.5 0.5 0.5 1]` (중간 회색) |

## 주의할 점

- 반대색 채널 연구처럼 두 색상 사이를 오가는 격자가 필요할 때 `CreateProceduralColorGrating` 셰이더를 호출하는 표준 패턴을 보여 줍니다.
- 절차적 셰이더 기반이므로 GLSL 셰이더를 지원하는 GPU가 필요하며, 파일 위치는 `Psychtoolbox/PsychDemos/ProceduralColorGratingDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ProceduralColorGratingDemo](https://psychtoolbox.org/docs/ProceduralColorGratingDemo) · 확인: 2026-12-26 · 관련: [CreateProceduralColorGrating](../PsychGLImageProcessing/CreateProceduralColorGrating.md), [ProceduralGaborDemo](ProceduralGaborDemo.md), [ProceduralSquareWaveDemo](ProceduralSquareWaveDemo.md)</sub>
