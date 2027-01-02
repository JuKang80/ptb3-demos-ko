# MouseTraceDemo2 — 프레임버퍼 유지 마우스 궤적 그리기 데모

> 📘 원문 번역본: [MouseTraceDemo2 — 원문 충실 번역](../../docs-full-ko/PsychDemos/MouseTraceDemo2.md)

`MouseTraceDemo`와 동일하게 마우스로 곡선을 그리되, `Screen('Flip')`이 화면 전환 후 프레임버퍼를 지우지 않도록 요청해 매 프레임 전체 궤적을 다시 그리지 않는 효율화 데모입니다. 최적 성능을 위해 `PsychImaging` 이미징 파이프라인을 함께 사용합니다.

## 자주 쓰는 예시

```matlab
MouseTraceDemo2;  % 프레임버퍼 유지 방식의 효율적인 마우스 궤적 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(원문 미기재)` | 공식 문서에 호출 인자가 기재되어 있지 않음 | — |

## 주의할 점

- `Screen('Flip')`의 프레임버퍼 비소거(dontclear) 모드를 활용해 이전 궤적을 보존하므로 궤적이 길어져도 매 프레임 전체를 다시 그리는 부하를 피할 수 있습니다.
- 최적 성능을 위해 `PsychImaging` 이미징 파이프라인을 사용합니다. 기본 구현은 `MouseTraceDemo`, 다중 마우스 확장은 `MouseTraceDemo3`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MouseTraceDemo2.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MouseTraceDemo2](https://psychtoolbox.org/docs/MouseTraceDemo2) · 확인: 2026-12-26 · 관련: [MouseTraceDemo](MouseTraceDemo.md), [MouseTraceDemo3](MouseTraceDemo3.md), [GetMouse](../PsychBasic/GetMouse.md), [Flip](../Screen/Flip.md), [PsychImaging](../PsychImaging.md)</sub>
