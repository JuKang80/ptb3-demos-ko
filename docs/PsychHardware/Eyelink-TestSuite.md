# Eyelink('TestSuite') — EyeLink 콜백 테스트 루틴 실행

> 📘 원문 번역본: [Eyelink('TestSuite') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-TestSuite.md)

합성 테스트 이미지 표시 등 등록된 EyeLink 콜백 함수가 정상 동작하는지 검증하는 내장 테스트 루틴을 실행합니다.

## 자주 쓰는 예시

```matlab
Eyelink('Initialize', 'PsychEyelinkDispatchCallback');
Eyelink('TestSuite');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 등록된 콜백 함수에 대한 합성 이미지 표시 등 테스트 루틴을 실행 | — |

## 주의할 점

- 커스텀 디스플레이 콜백 함수를 작성했거나 `PsychEyelinkDispatchCallback` 연동을 점검할 때 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-TestSuite](https://psychtoolbox.org/docs/Eyelink-TestSuite) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('Initialize')](Eyelink-Initialize.md), [EyelinkTests](EyelinkTests.md)</sub>
