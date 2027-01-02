# LineStippleDemo — 점선·파선 그리기 데모

> 📘 원문 번역본: [LineStippleDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/LineStippleDemo.md)

`Screen('LineStipple')`과 `Screen('DrawLine')`을 사용해 화면에 점선과 파선(stippled line)을 그리는 방법을 보여 주는 간단한 데모입니다.

## 자주 쓰는 예시

```matlab
LineStippleDemo;  % Screen('LineStipple')과 Screen('DrawLine')으로 점선·파선 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(없음)` | 입력 인자 없이 실행하는 데모 함수 | — |

## 주의할 점

- 선 패턴은 `Screen('LineStipple')`로 설정하고 실제 선 그리기는 `Screen('DrawLine')`으로 수행합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/LineStippleDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/LineStippleDemo](https://psychtoolbox.org/docs/LineStippleDemo) · 확인: 2026-12-26 · 관련: [DrawLine](../Screen/DrawLine.md), [DrawLines](../Screen/DrawLines.md), [LinesDemo](LinesDemo.md)</sub>
