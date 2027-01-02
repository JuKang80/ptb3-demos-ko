# ArcDemo — FillArc·FrameArc 파이 차트 그리기 데모

> 📘 원문 번역본: [ArcDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ArcDemo.md)

`Screen('FillArc')`와 호 윤곽선 그리기를 이용해 세 가지 색의 호로 파이 차트를 만들고, 다른 호로 일부를 덮는 과정을 시연하는 데모입니다.

## 자주 쓰는 예시

```matlab
ArcDemo; % 인자 없이 실행 (키 입력마다 채운 호·1px 윤곽선·5px 윤곽선 순차 표시)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| (없음) | 이 데모는 입력 인자를 받지 않습니다. | - |

## 주의할 점

- 먼저 빨강·파랑·초록 호 3개로 원형 파이 차트를 그린 뒤 다른 호로 일부를 가리고, 키 입력에 따라 1픽셀 및 5픽셀 두께의 호 윤곽선을 차례로 보여 준 뒤 종료합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/ArcDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ArcDemo](https://psychtoolbox.org/docs/ArcDemo) · 확인: 2026-12-26 · 관련: [FillArc](../Screen/FillArc.md), [FrameArc](../Screen/FrameArc.md)</sub>
