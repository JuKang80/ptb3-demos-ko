# Eyelink('DriftCorrStart') — 드리프트 보정 시작

> 📘 원문 번역본: [Eyelink('DriftCorrStart') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-DriftCorrStart.md)

지정한 화면 좌표 `(x, y)`에 목표를 두고 EyeLink 드리프트 보정(drift correction) 절차를 시작합니다.

## 자주 쓰는 예시

```matlab
status = Eyelink('DriftCorrStart', centerX, centerY, 0, 1, 0);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `x`, `y` | 드리프트 보정 목표점의 화면 x·y 좌표 | 필수 |
| `dtype` | 보정 루틴 선택(`0`=`eyelink_driftcorr_start()`, `1`=`do_drift_correct()`) | `0` |
| `dodraw` | `dtype=1`일 때 목표 그리기 주체(`1`=Eyelink 자동 그리기, `0`=사용자 코드 직접 그리기) | `1` |
| `allow_setup` | `ESC` 키 입력 시 동작(`1`=Eyelink 설정 메뉴 진입 허용, `0`=드리프트 보정 종료) | `0` |
| `status` *(반환)* | 드리프트 보정 시작·수행 상태 코드(선택 반환값) | — |

## 주의할 점

- 대부분의 실험에서는 저수준 `DriftCorrStart`를 직접 다루기보다 고수준 래퍼인 `EyelinkDoDriftCorrection`을 호출하는 편이 간편합니다.
- 보정 완료 여부와 보정값 적용은 `Eyelink('CalResult')`와 `Eyelink('ApplyDriftCorr')`로 처리합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-DriftCorrStart](https://psychtoolbox.org/docs/Eyelink-DriftCorrStart) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('ApplyDriftCorr')](Eyelink-ApplyDriftCorr.md), [Eyelink('CalResult')](Eyelink-CalResult.md), [EyelinkDoDriftCorrection](EyelinkDoDriftCorrection.md)</sub>
