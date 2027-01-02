# Eyelink('StartSetup') — 트래커 설정 모드 진입

> 📘 원문 번역본: [Eyelink('StartSetup') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-StartSetup.md)

EyeLink 트래커를 카메라 확인·캘리브레이션·검증을 수행하는 설정(setup) 모드로 전환합니다.

## 자주 쓰는 예시

```matlab
result = Eyelink('StartSetup', 1);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `stype` | 실행 루틴 선택(`0`=`eyelink_start_setup()`, `1`=`do_tracker_setup()`) | `0` |
| `result` *(반환)* | 설정 모드 진입 결과 코드(선택 반환값) | — |

## 주의할 점

- 일반 실험 스크립트에서는 저수준 `StartSetup`을 직접 쓰기보다 콜백과 키 입력을 함께 처리하는 `EyelinkDoTrackerSetup`을 호출하는 편이 편리합니다.
- `stype=0`으로 진입한 뒤에는 `Eyelink('WaitForModeReady')`로 모드 전환 완료를 기다립니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-StartSetup](https://psychtoolbox.org/docs/Eyelink-StartSetup) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [EyelinkDoTrackerSetup](EyelinkDoTrackerSetup.md), [Eyelink('WaitForModeReady')](Eyelink-WaitForModeReady.md)</sub>
