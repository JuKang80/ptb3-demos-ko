# LinesDemo — DrawLines 선 움직임 데모

> 📘 원문 번역본: [LinesDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/LinesDemo.md)

`DotDemo`에서 파생된 데모로, `Screen('DrawLines')` 하위 명령을 사용해 움직이는 선 자극을 화면에 그리는 예시입니다.

## 자주 쓰는 예시

```matlab
LinesDemo;  % Screen('DrawLines') 기반 움직이는 선 애니메이션 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 실행하는 데모 함수 | — |

## 주의할 점

- 원문 문서에서 이 데모는 빠르게 시작해 보도록 만든 임시 구현(quick & dirty hack)이며, 실전 코드에서는 피해야 할 비효율적인 기법이 많이 포함되어 있다고 명시적으로 경고합니다.
- 실제 실험 자극 코드를 작성할 때는 이 파일을 그대로 복사하지 말고 효율적인 `Screen('DrawLines')` 호출 패턴과 `DotDemo`를 함께 참고합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/LinesDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/LinesDemo](https://psychtoolbox.org/docs/LinesDemo) · 확인: 2026-12-26 · 관련: [DrawLines](../Screen/DrawLines.md), [DotDemo](DotDemo.md), [LineStippleDemo](LineStippleDemo.md)</sub>
