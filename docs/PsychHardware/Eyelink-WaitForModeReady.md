# Eyelink('WaitForModeReady') — 트래커 모드 전환 완료 대기

> 📘 원문 번역본: [Eyelink('WaitForModeReady') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-WaitForModeReady.md)

EyeLink 트래커에 모드 변경 명령을 보낸 뒤 실제 전환이 완료될 때까지 지정 시간 동안 대기합니다.

## 자주 쓰는 예시

```matlab
Eyelink('StartSetup');
result = Eyelink('WaitForModeReady', 500);
if result ~= 0
    warning('트래커 모드 전환 대기 시간 초과');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `maxwait` | 모드 전환 완료를 기다릴 최대 시간(밀리초) | 필수 |
| `result` *(반환)* | 전환 결과(`0`=전환 완료, `0` 이외=시간 초과 또는 트래커 오류, 선택 반환값) | — |

## 주의할 점

- 모드 변경 명령 직후 트래커 내부 전환에 보통 5~30ms가 추가로 걸리므로, 모드 변경 함수 직후에 호출합니다.
- `0`이 아닌 값이 반환되면 트래커가 아직 대기 중이거나 오류가 발생한 상태입니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-WaitForModeReady](https://psychtoolbox.org/docs/Eyelink-WaitForModeReady) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('SetOfflineMode')](Eyelink-SetOfflineMode.md), [Eyelink('TrackerMode')](Eyelink-TrackerMode.md), [Eyelink('StartSetup')](Eyelink-StartSetup.md)</sub>
