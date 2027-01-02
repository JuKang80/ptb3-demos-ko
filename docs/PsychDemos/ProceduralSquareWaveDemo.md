# ProceduralSquareWaveDemo — 절차적 Aperture 구형파 격자 데모

> 📘 원문 번역본: [ProceduralSquareWaveDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ProceduralSquareWaveDemo.md)

GPU 절차적 GLSL 셰이더를 이용해 Aperture가 적용된 구형파 격자(square-wave grating)를 빠르게 그리는 데모입니다.

## 자주 쓰는 예시

```matlab
ProceduralSquareWaveDemo;     % 기본 모드로 구형파 격자 표시
ProceduralSquareWaveDemo(1);  % 벤치마크 모드로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `benchmark` | 벤치마크 모드 실행 플래그 (`0`: 기본 표시, 양수: 벤치마크) | `0` |

## 주의할 점

- GLSL 셰이딩 언어와 버텍스·프래그먼트 셰이더를 지원하는 그래픽 하드웨어에서만 동작합니다.
- 셰이더 생성 함수의 세부 옵션은 `CreateProceduralSquareWaveGrating` 문서를 참고하며, 파일 위치는 `Psychtoolbox/PsychDemos/ProceduralSquareWaveDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ProceduralSquareWaveDemo](https://psychtoolbox.org/docs/ProceduralSquareWaveDemo) · 확인: 2026-12-26 · 관련: [CreateProceduralSquareWaveGrating](../PsychGLImageProcessing/CreateProceduralSquareWaveGrating.md), [ProceduralSmoothedApertureSineGratingDemo](ProceduralSmoothedApertureSineGratingDemo.md), [ProceduralColorGratingDemo](ProceduralColorGratingDemo.md), [ProceduralGaborDemo](ProceduralGaborDemo.md)</sub>
