# Datapixx('EnableGcdShiftHardwareBridge') — PROPixx 시선 위치 하드웨어 브리지 전송 켜기

> 📘 원문 번역본: [Datapixx('EnableGcdShiftHardwareBridge') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableGcdShiftHardwareBridge.md)

PROPixx 컨트롤러가 비디오 신호의 각 수평 라인 끝부분을 이용해 PROPixx 프로젝터로 시선 위치(GCD) 정보를 실시간 전송하도록 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('SetGcdShiftHardwareMode', 1);    % ADC0/1 기반 시선 좌표 전송 모드 선택
Datapixx('EnableGcdShiftHardwareBridge');  % 비디오 신호 기반 시선 위치 전송 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnableGcdShiftHardwareBridge'`만 전달 | — |

## 주의할 점

- 이 기능을 켤 때는 `SetGcdShiftHardwareMode`로 시선 위치 입력 소스(0=고정 0, 1=ADC0/1, 2=DIN)를 함께 지정해야 합니다.
- 전체 PROPixx 시선 조건부 디스플레이(GCD) 구성은 `PROPixxGCDDemo.m` 예제를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableGcdShiftHardwareBridge](https://psychtoolbox.org/docs/Datapixx-EnableGcdShiftHardwareBridge) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableGcdShiftHardwareBridge')](Datapixx-DisableGcdShiftHardwareBridge.md), [Datapixx('SetGcdShiftHardwareMode')](Datapixx-SetGcdShiftHardwareMode.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
