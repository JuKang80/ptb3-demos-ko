# Eyelink('TargetCheck') — 캘리브레이션 목표 위치 조회

> 📘 원문 번역본: [Eyelink('TargetCheck') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-TargetCheck.md)

캘리브레이션 또는 드리프트 보정 중 현재 표시해야 할 목표(target)의 화면 픽셀 좌표와 표시 여부를 가져옵니다.

## 자주 쓰는 예시

```matlab
[visible, targetX, targetY] = Eyelink('TargetCheck');
if visible
    Screen('DrawDots', window, [targetX; targetY], 12, [255 255 255], [], 2);
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `result` *(반환)* | 목표 표시 여부(`1`=목표 보임, `0`=보이지 않음) | — |
| `tx` *(반환)* | 목표의 화면 픽셀 X 좌표 | — |
| `ty` *(반환)* | 목표의 화면 픽셀 Y 좌표 | — |

## 주의할 점

- 커스텀 캘리브레이션·드리프트 보정 화면을 직접 그릴 때 사용하며, `result`가 `1`일 때만 `tx`, `ty` 위치에 타깃을 그립니다.
- 기본 콜백(`PsychEyelinkDispatchCallback`)을 사용하면 목표 그리기가 자동으로 처리됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-TargetCheck](https://psychtoolbox.org/docs/Eyelink-TargetCheck) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [EyelinkDoTrackerSetup](EyelinkDoTrackerSetup.md), [EyelinkDoDriftCorrection](EyelinkDoDriftCorrection.md)</sub>
