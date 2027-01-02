# ClutAnimDemo — CLUT 애니메이션 격자 데모

> 📘 원문 번역본: [ClutAnimDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ClutAnimDemo.md)

`Screen('LoadNormalizedGammaTable')` 또는 `PsychImaging` 영상 처리 파이프라인의 `CLUT` 애니메이션 기능으로 움직이는 격자(grating)를 표시하는 데모입니다.

## 자주 쓰는 예시

```matlab
ClutAnimDemo;    % 권장 방식(method = 2, PsychImaging 파이프라인 CLUT 애니메이션)으로 실행
ClutAnimDemo(1); % Screen('Flip')과 하드웨어 감마 표 동기화를 시도하는 방식 실행
ClutAnimDemo(0); % 하드웨어 감마 표를 즉시 갱신하는 구형 방식 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `method` | CLUT 갱신 방식 (`0`: 하드웨어 감마 표 즉시 갱신, `1`: `Flip` 동기화 시도, `2`: `PsychImaging` 파이프라인 CLUT 애니메이션) | `2` |

## 주의할 점

- `CLUT` 애니메이션은 비효율적이고 타이밍이 불안정한 구식 기법이므로, 현대 실험에서는 일반 `Texture`나 셰이더 기반 애니메이션을 우선 고려합니다.
- `method = 2`가 타이밍 정밀도를 신뢰할 수 있고 Windows에서도 동작하는 유일한 방식이며(최신 GPU 필요·약간의 연산 비용 추가), `method = 1`은 동기화를 보장하지 못하고 `method = 0`은 가장 불안정합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/ClutAnimDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ClutAnimDemo](https://psychtoolbox.org/docs/ClutAnimDemo) · 확인: 2026-12-26 · 관련: [PsychImaging](../PsychImaging.md), [LoadNormalizedGammaTable](../Screen/LoadNormalizedGammaTable.md), [Flip](../Screen/Flip.md)</sub>
