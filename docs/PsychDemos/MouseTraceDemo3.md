# MouseTraceDemo3 — 다중 마우스 동시 그리기 데모

> 📘 원문 번역본: [MouseTraceDemo3 — 원문 충실 번역](../../docs-full-ko/PsychDemos/MouseTraceDemo3.md)

Linux의 Multi-Pointer-X(MPX)를 활용해 여러 대의 마우스나 포인팅 장치로 여러 사용자가 화면에 동시에 곡선을 그리는 데모입니다. `MouseTraceDemo2`에서 파생된 다중 포인터 확장 버전입니다.

## 자주 쓰는 예시

```matlab
MouseTraceDemo3;  % Linux Multi-Pointer-X 기반 다중 마우스 동시 그리기 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(원문 미기재)` | 공식 문서에 호출 인자가 기재되어 있지 않음 | — |

## 주의할 점

- Linux의 Multi-Pointer-X(MPX) 기능에 의존하므로 Linux 외 운영체제나 MPX를 지원하지 않는 디스플레이 서버에서는 의도대로 동작하지 않습니다.
- 단일 마우스 기본 예제는 `MouseTraceDemo`, 프레임버퍼 유지 효율판은 `MouseTraceDemo2`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MouseTraceDemo3.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/MouseTraceDemo3](https://psychtoolbox.org/docs/MouseTraceDemo3) · 확인: 2026-12-26 · 관련: [MouseTraceDemo](MouseTraceDemo.md), [MouseTraceDemo2](MouseTraceDemo2.md), [GetMouse](../PsychBasic/GetMouse.md)</sub>
