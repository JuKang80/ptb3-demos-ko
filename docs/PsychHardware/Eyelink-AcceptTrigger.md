# Eyelink('AcceptTrigger') — 목표 응시 수용 트리거 전송

> 📘 원문 번역본: [Eyelink('AcceptTrigger') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-AcceptTrigger.md)

EyeLink 보정 또는 드리프트 보정 중에 현재 목표 응시(fixation)를 수용하라는 트리거 신호를 트래커로 전송합니다.

## 자주 쓰는 예시

```matlab
result = Eyelink('AcceptTrigger');   % 현재 목표 응시 수용 트리거 전송
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `result` *(반환)* | 트리거 전송 결과 코드(선택 반환값) | — |

## 주의할 점

- 자동 수용 대신 실험자 키 입력이나 코드 조건에 맞춰 드리프트 보정·캘리브레이션 타깃을 수동 수용할 때 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-AcceptTrigger](https://psychtoolbox.org/docs/Eyelink-AcceptTrigger) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('DriftCorrStart')](Eyelink-DriftCorrStart.md), [Eyelink('ApplyDriftCorr')](Eyelink-ApplyDriftCorr.md), [Eyelink('CalResult')](Eyelink-CalResult.md)</sub>
