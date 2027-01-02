# SpriteDemo — 마우스를 따라가는 스프라이트 데모

> 📘 원문 번역본: [SpriteDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/SpriteDemo.md)

오프스크린 창에 그린 스프라이트 이미지를 매 프레임 화면으로 복사해, 대형 커서처럼 마우스를 따라 움직이게 하는 애니메이션 데모입니다.

## 자주 쓰는 예시

```matlab
SpriteDemo;  % 마우스를 따라 움직이는 스프라이트 애니메이션 데모 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 호출 인자 없이 기본 스프라이트 데모 실행 | — |

## 주의할 점

- 모든 프레임을 미리 계산하는 동영상 방식(`MovieDemo`)과 달리, 비교적 작은 물체가 예측 불가능한 경로로 움직일 때 스프라이트 방식이 더 적합합니다.
- 스프라이트 이미지를 담은 오프스크린 창 하나를 만든 뒤, 매 프레임 `Screen('CopyWindow')`의 목적지 `rect` 인자에 새 좌표를 넘겨 화면에 복사합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/SpriteDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/SpriteDemo](https://psychtoolbox.org/docs/SpriteDemo) · 확인: 2026-12-26 · 관련: [CopyWindow](../Screen/CopyWindow.md), [MouseTraceDemo](MouseTraceDemo.md)</sub>
