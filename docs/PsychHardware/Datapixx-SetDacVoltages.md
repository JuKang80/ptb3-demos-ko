# Datapixx('SetDacVoltages') — DAC 채널 전압 설정

> 📘 원문 번역본: [Datapixx('SetDacVoltages') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetDacVoltages.md)

지정한 DAC 출력 채널들의 전압을 한 번에 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetDacVoltages', [0 2.5 3 -2.5]);          % 채널 0=+2.5V, 채널 3=-2.5V
Datapixx('SetDacVoltages', [0:3 ; 5 4 3 2]);         % 2차원 배열로 채널 0~3 일괄 설정
Datapixx('RegWrRd');                                 % 하드웨어에 반영
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `channelVoltagePairs` | `[채널 전압 ...]` 쌍의 1차원 목록 또는 `[채널들; 전압들]` 형태의 2차원 배열 | 필수 |

## 주의할 점

- 실제 출력에 반영하려면 `RegWr`·`RegWrRd` 등 레지스터 쓰기 명령과 함께 사용합니다. 예시는 `DatapixxDac*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetDacVoltages](https://psychtoolbox.org/docs/Datapixx-SetDacVoltages) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetDacVoltages')](Datapixx-GetDacVoltages.md), [Datapixx('SetDacSchedule')](Datapixx-SetDacSchedule.md), [Datapixx('EnableDacAdcLoopback')](Datapixx-EnableDacAdcLoopback.md)</sub>
