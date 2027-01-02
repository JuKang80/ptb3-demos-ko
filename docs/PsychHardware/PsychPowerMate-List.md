# PsychPowerMate('List') — 연결된 PowerMate 장치 목록 조회

시스템에 연결된 모든 Griffin PowerMate 장치의 `deviceId` 목록을 반환해 `'Open'` 호출 시 특정 장치를 선택할 수 있게 하는 명령입니다.

## 자주 쓰는 예시

```matlab
deviceIds = PsychPowerMate('List');
handle = PsychPowerMate('Open', deviceIds(1));
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(인자 없음)* | 연결된 PowerMate 장치의 `deviceId` 벡터 반환 | — |

## 주의할 점

- PowerMate 하드웨어는 일련번호를 제공하지 않으므로 `deviceIds`는 현재 세션 동안만 유효하며, 장치를 분리·재연결하면 ID가 바뀔 수 있습니다.
- Linux에서는 udev 규칙으로 특정 USB 포트에 고정 ID를 매핑할 수 있지만, Windows에서는 포트 이동 시 ID가 구분되지 않을 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPowerMate](https://psychtoolbox.org/docs/PsychPowerMate) · 확인: 2026-12-25 · 관련: [PsychPowerMate](PsychPowerMate.md), [PsychPowerMate('Open')](PsychPowerMate-Open.md), [PsychPowerMate('Close')](PsychPowerMate-Close.md)</sub>
