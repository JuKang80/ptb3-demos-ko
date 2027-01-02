# Eyelink('CurrentMode') — 현재 트래커 상태 비트 플래그 조회

> 📘 원문 번역본: [Eyelink('CurrentMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-CurrentMode.md)

EyeLink 트래커의 현재 동작 상태를 비트 플래그 정수로 반환합니다.

## 자주 쓰는 예시

```matlab
mode = Eyelink('CurrentMode');
if mode == -1
    error('EyeLink 연결이 끊어졌습니다.');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` *(반환)* | 현재 트래커 상태 비트 플래그(`-1`=연결 끊김, `0`=알 수 없음) | — |

## 주의할 점

- 모드 전환이 완료될 때까지 대기해야 할 때는 `Eyelink('WaitForModeReady')`와 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-CurrentMode](https://psychtoolbox.org/docs/Eyelink-CurrentMode) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('TrackerMode')](Eyelink-TrackerMode.md), [Eyelink('WaitForModeReady')](Eyelink-WaitForModeReady.md)</sub>
