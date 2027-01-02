# Datapixx('DisableGcdShiftHardwareBridge') — PROPixx 시선 위치 하드웨어 브리지 전송 끄기

> 📘 원문 번역본: [Datapixx('DisableGcdShiftHardwareBridge') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisableGcdShiftHardwareBridge.md)

PROPixx 컨트롤러가 비디오 신호를 통해 PROPixx 프로젝터로 시선 위치(GCD) 정보를 전송하는 하드웨어 브리지 기능을 끄는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisableGcdShiftHardwareBridge');  % 비디오 신호 기반 시선 위치 전송 끄기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisableGcdShiftHardwareBridge'`만 전달 | — |

## 주의할 점

- 시선 조건부 디스플레이(Gaze Contingent Display, GCD) 실험이 끝나면 이 명령과 `RegWrRd`로 하드웨어 브리지 전송을 해제합니다.
- 전체 PROPixx GCD 구성 절차는 `PROPixxGCDDemo.m` 예제를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisableGcdShiftHardwareBridge](https://psychtoolbox.org/docs/Datapixx-DisableGcdShiftHardwareBridge) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableGcdShiftHardwareBridge')](Datapixx-EnableGcdShiftHardwareBridge.md), [Datapixx('SetGcdShiftHardwareMode')](Datapixx-SetGcdShiftHardwareMode.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
