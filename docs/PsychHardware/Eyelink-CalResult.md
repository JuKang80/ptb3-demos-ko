# Eyelink('CalResult') — 교정·드리프트 보정 완료 여부 확인

> 📘 원문 번역본: [Eyelink('CalResult') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-CalResult.md)

진행 중인 교정(calibration) 또는 드리프트 보정이 완료되었는지 확인하고 결과 상수를 반환합니다.

## 자주 쓰는 예시

```matlab
result = Eyelink('CalResult');   % OK_RESULT / ABORT_RESULT / NO_REPLY 반환
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `result` *(반환)* | 보정 완료 상태(`OK_RESULT`, `ABORT_RESULT`, `NO_REPLY` 중 하나) | — |

## 주의할 점

- 결과를 한 번 읽으면 내부 상태가 `NO_REPLY`로 초기화되므로, 반환값은 변수에 저장해 판정에 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-CalResult](https://psychtoolbox.org/docs/Eyelink-CalResult) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('CalMessage')](Eyelink-CalMessage.md), [Eyelink('DriftCorrStart')](Eyelink-DriftCorrStart.md), [Eyelink('ApplyDriftCorr')](Eyelink-ApplyDriftCorr.md)</sub>
