# Eyelink('TrackerMode') — 원시 EyeLink 모드 번호 조회

> 📘 원문 번역본: [Eyelink('TrackerMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-TrackerMode.md)

트래커의 현재 상태를 `eyelink.h`에 정의된 원시(raw) 모드 번호로 반환합니다.

## 자주 쓰는 예시

```matlab
mode = Eyelink('TrackerMode');
if mode == el.IN_RECORD_MODE
    fprintf('기록 중입니다.\n');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` *(반환)* | `eyelink.h` 기준 원시 EyeLink 모드 번호(선택 반환값) | — |

## 주의할 점

- 모드 상수는 `EyelinkInitDefaults`로 생성한 `el` 구조체의 상수 필드와 비교하면 가독성이 높습니다.
- 비트 플래그 형태의 복합 상태가 필요하면 `Eyelink('CurrentMode')`를 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-TrackerMode](https://psychtoolbox.org/docs/Eyelink-TrackerMode) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('CurrentMode')](Eyelink-CurrentMode.md), [Eyelink('WaitForModeReady')](Eyelink-WaitForModeReady.md), [EyelinkInitDefaults](EyelinkInitDefaults.md)</sub>
