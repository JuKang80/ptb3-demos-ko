# PsychDataPixx — VPixx DataPixx 고수준 제어 드라이버

> 📘 원문 번역본: [PsychDataPixx — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychDataPixx.md)

VPixx DataPixx 장치의 연결 관리, 시각 자극 시작 시점(onset) 타임스탬프 기록, PSYNC 동기화, `PsychImaging` 기반 고정밀 비디오·스테레오 모드 연동을 담당하는 고수준 드라이버입니다.

## 자주 쓰는 예시

```matlab
PsychDataPixx('Open');
PsychDataPixx('LogOnsetTimestamps', 2);
Screen('Flip', window);
timestampLog = PsychDataPixx('GetTimestampLog', 1);
PsychDataPixx('Close');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | 하위 명령(`'Open'`, `'Close'`, `'SetDummyMode'`, `'LogOnsetTimestamps'`, `'GetLastOnsetTimestamp'`, `'GetPreciseTime'`, `'GetTimestampLog'`, `'ClearTimestampLog'`, `'BoxsecsToGetsecs'`, `'FastBoxsecsToGetsecs'`, `'RequestPsyncedUpdate'`, `'FlipCount'`, `'ExecuteAtFlipCount'`, `'LoadIdentityClut'`, `'Verbosity'`, `'PsyncTimeoutFrames'` 등) | 필수 |
| `varargin` | 선택한 하위 명령에 필요한 모드·타임스탬프·창 핸들 등 추가 인자 | 명령별 기본값 |

## 주의할 점

- 저수준 MEX 드라이버인 `Datapixx`가 설치되어 있어야 동작하며, 하드웨어 없이 개발할 때는 모든 명령보다 먼저 `PsychDataPixx('SetDummyMode', 1)`을 호출합니다.
- `PsychImaging`으로 연 연결은 온스크린 창을 닫을 때 자동 해제되므로, 스크립트에서 직접 `'Open'`을 호출한 경우에만 마지막에 `'Close'`를 호출합니다.
- 비디오 모드 설정(`SetVideoMode` 등)과 내부 콜백(`-1`, `0`, `1`, `2`, `3`, `PerformPostWindowOpenSetup`, `CheckGPUSanity`)은 보통 `PsychImaging` 파이프라인이 자동 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychDataPixx](https://psychtoolbox.org/docs/PsychDataPixx) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [PsychDataPixx('Open')](PsychDataPixx-Open.md), [PsychDataPixx('LogOnsetTimestamps')](PsychDataPixx-LogOnsetTimestamps.md), [PsychDataPixx('GetTimestampLog')](PsychDataPixx-GetTimestampLog.md), [PsychDataPixx('Close')](PsychDataPixx-Close.md), [PsychImaging](../PsychImaging.md)</sub>
