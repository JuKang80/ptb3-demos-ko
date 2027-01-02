# Griffin PowerMate — PsychPowerMate가 지원하는 USB 회전 노브 개요

Linux 전용 `PsychPowerMate` 드라이버로 제어하는 Griffin Technology PowerMate USB 회전 노브·버튼 입력 장치 개요입니다.

## 자주 쓰는 예시

```matlab
devHandle = PsychPowerMate('Open');
[button, dialPos] = PsychPowerMate('Get', devHandle);
PsychPowerMate('Close', devHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(장치 개요)* | PowerMate USB 노브 제어는 `PsychPowerMate('Open')`, `'Get'`, `'SetBrightness'`, `'Close'` 등으로 수행 | — |

## 주의할 점

- `PsychPowerMate` 드라이버는 Linux 전용으로 제공됩니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHardware](https://psychtoolbox.org/docs/PsychHardware) · 확인: 2026-12-26 · 관련: [PsychPowerMate](PsychPowerMate.md), [PsychPowerMate('Open')](PsychPowerMate-Open.md), [PsychPowerMate('Get')](PsychPowerMate-Get.md), [PsychHardware](PsychHardware.md)</sub>
