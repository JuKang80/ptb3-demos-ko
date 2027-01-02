# DrawingStuffTest — 기본 도형 그리기 명령 동작 테스트

> 📘 원문 번역본: [DrawingStuffTest — 원문 충실 번역](../../docs-full-ko/PsychTests/DrawingStuffTest.md)

macOS(OS X) 환경에서 `Screen('FrameRect')`, `Screen('DrawLine')`, `Screen('FillPoly')`, `Screen('FramePoly')` 4가지 기본 도형 그리기 명령이 정상 동작하는지 실행해 보는 테스트 스크립트입니다.

## 자주 쓰는 예시

```matlab
DrawingStuffTest;  % 인자 없이 스크립트로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 스크립트 형태로 실행되며 별도 입력 인자를 받지 않음 | — |

## 주의할 점

- `FrameRect`, `DrawLine`, `FillPoly`, `FramePoly` 호출 결과를 화면에 그려 육안으로 확인하는 간단한 테스트입니다.
- 개별 도형 명령의 인자와 좌표 규약은 각 `Screen` 하위 명령 문서를 참고합니다. 파일 위치는 `Psychtoolbox/PsychTests/DrawingStuffTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/DrawingStuffTest](https://psychtoolbox.org/docs/DrawingStuffTest) · 확인: 2026-12-25 · 관련: [FrameRect](../Screen/FrameRect.md), [DrawLine](../Screen/DrawLine.md), [FillPoly](../Screen/FillPoly.md), [FramePoly](../Screen/FramePoly.md)</sub>
