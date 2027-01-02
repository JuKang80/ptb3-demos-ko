# MouseTraceDemo — 마우스 궤적 그리기 기본 데모

> 📘 원문 번역본: [MouseTraceDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/MouseTraceDemo.md)

화면에서 마우스 움직임을 추적해 곡선(윤곽)을 그리는 기본 데모입니다. `GetMouse`로 마우스 좌표를 읽어 화면에 궤적을 표시하는 가장 단순한 예시를 보여 줍니다.

## 자주 쓰는 예시

```matlab
MouseTraceDemo;  % 기본 마우스 궤적 그리기 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(원문 미기재)` | 공식 문서 호출 구문(`MouseTraceDemo`)에 별도 입력 인자가 기재되어 있지 않음 | — |

## 주의할 점

- 매 프레임 전체 궤적을 다시 그리는 기본 방식이므로, 프레임버퍼를 지우지 않고 누적해 더 빠르게 그리려면 `MouseTraceDemo2`를 참고합니다.
- Linux에서 여러 포인팅 장치의 동시 그리기가 필요하면 `MouseTraceDemo3`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MouseTraceDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MouseTraceDemo](https://psychtoolbox.org/docs/MouseTraceDemo) · 확인: 2026-12-26 · 관련: [MouseTraceDemo2](MouseTraceDemo2.md), [MouseTraceDemo3](MouseTraceDemo3.md), [GetMouse](../PsychBasic/GetMouse.md)</sub>
