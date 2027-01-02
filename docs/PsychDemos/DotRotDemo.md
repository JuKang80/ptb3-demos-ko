# DotRotDemo — 회전하는 점 패턴 애니메이션 데모

> 📘 원문 번역본: [DotRotDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/DotRotDemo.md)

`Screen('DrawDots')`를 사용해 점들이 원형으로 회전하는 운동 패턴을 보여 주는 데모입니다.

## 자주 쓰는 예시

```matlab
DotRotDemo;    % 회전하는 점 패턴 애니메이션 실행 (키 입력 또는 마우스 클릭으로 종료)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 입력 인자 없이 바로 실행하며, 점 개수·프레임 간격·회전 모드 등은 소스 상단 변수에서 직접 수정 | — |

## 주의할 점

- 소스 상단의 `ndots`, `waitframes`, `rot_flag` 등의 변수를 변경해 점 개수와 움직임 특성을 실험할 수 있습니다.
- 아무 키나 마우스 클릭으로 종료하며 기본 1000프레임 실행 후 자동 종료됩니다. 파일 위치는 `Psychtoolbox/PsychDemos/DotRotDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DotRotDemo](https://psychtoolbox.org/docs/DotRotDemo) · 확인: 2026-12-26 · 관련: [DotDemo](DotDemo.md), [DotDemoStencil](DotDemoStencil.md), [DrawDots](../Screen/DrawDots.md)</sub>
