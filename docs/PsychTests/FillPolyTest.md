# FillPolyTest — Screen('FillPoly') 오목 다각형 감지·렌더링 테스트

> 📘 원문 번역본: [FillPolyTest — 원문 충실 번역](../../docs-full-ko/PsychTests/FillPolyTest.md)

`Screen('FillPoly')`가 오목(concave) 다각형을 올바르게 감지해 정확히 채우고 있는지와 렌더링 속도를 확인하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
FillPolyTest;  % 나비(Butterfly) 모양 오목 다각형 렌더링 정확도·속도 테스트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 별도 입력 인자 없이 오목 다각형 테스트를 실행 | — |

## 주의할 점

- `Screen('FillPoly')`는 볼록 다각형을 `GL_POLYGON`으로 빠르게 그리고, 오목 다각형은 GLU 테셀레이터(tessellator)를 거쳐 상대적으로 느리게 그립니다.
- 테스트에서 나비 모양 오목 다각형이 비정상적으로 채워진다면 오목성 감지에 실패해 `GL_POLYGON` 경로로 잘못 그려졌다는 뜻입니다. 파일 위치는 `Psychtoolbox/PsychTests/FillPolyTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/FillPolyTest](https://psychtoolbox.org/docs/FillPolyTest) · 확인: 2026-12-26 · 관련: [FillPoly](../Screen/FillPoly.md), [FramePoly](../Screen/FramePoly.md), [DrawingStuffTest](DrawingStuffTest.md)</sub>
