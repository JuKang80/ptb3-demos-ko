# PsychPowerMate('SetBrightness') — PowerMate LED 밝기 설정

연결된 Griffin PowerMate 노브의 내장 LED 밝기를 `0`~`255` 범위로 설정하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychPowerMate('SetBrightness', handle, 128);  % LED 밝기를 중간 수준으로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | `PsychPowerMate('Open')`으로 연 PowerMate 장치 핸들 | 필수 |
| `level` | LED 밝기 수준(`0`~`255`) | 필수 |

## 주의할 점

- Linux에서는 현재 `handle` 인자가 무시되며, Windows에서는 LED 밝기 설정이 동작하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPowerMate](https://psychtoolbox.org/docs/PsychPowerMate) · 확인: 2026-12-25 · 관련: [PsychPowerMate](PsychPowerMate.md), [PsychPowerMate('Open')](PsychPowerMate-Open.md)</sub>
