# Eyelink('ApplyDriftCorr') — 드리프트 보정값 적용

> 📘 원문 번역본: [Eyelink('ApplyDriftCorr') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-ApplyDriftCorr.md)

가장 최근 드리프트 보정(drift correction)에서 측정한 오프셋 보정값을 EyeLink 트래커에 적용합니다.

## 자주 쓰는 예시

```matlab
Eyelink('DriftCorrStart', centerX, centerY);
result = Eyelink('ApplyDriftCorr');   % 측정된 드리프트 보정값 적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `result` *(반환)* | 드리프트 보정 적용 결과 코드(선택 반환값) | — |

## 주의할 점

- `DriftCorrStart`와 `CalResult`로 드리프트 보정이 정상 완료되었는지 확인한 뒤 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-ApplyDriftCorr](https://psychtoolbox.org/docs/Eyelink-ApplyDriftCorr) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('DriftCorrStart')](Eyelink-DriftCorrStart.md), [Eyelink('CalResult')](Eyelink-CalResult.md), [EyelinkDoDriftCorrection](EyelinkDoDriftCorrection.md)</sub>
