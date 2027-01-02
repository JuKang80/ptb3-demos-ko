# Datapixx('EnableDoutButtonSchedules') — 버튼 입력으로 디지털 출력 스케줄 자동 시작

> 📘 원문 번역본: [Datapixx('EnableDoutButtonSchedules') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnableDoutButtonSchedules.md)

디지털 입력(`DIN0`~`DIN15`)에서 하강 에지(falling edge)가 감지될 때마다 해당 입력에 매핑된 디지털 출력(DOUT) 스케줄을 자동으로 시작하도록 설정하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnableDoutButtonSchedules', 0);  % 표준 구성(0)으로 버튼 연동 DOUT 스케줄 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | 동작 구성 모드(`0`=표준 구성, `1`=MRI 구성) | `0` |

## 주의할 점

- 16개 버튼 입력(`DIN0`~`DIN15`)은 서로 다른 16개 DOUT 스케줄을 트리거합니다: `DIN0`은 `SetDoutSchedule`로 지정한 기준 버퍼를 쓰고, `DIN1`~`DIN15`는 4kB 간격의 상위 주소 버퍼를 자동으로 사용합니다.
- 수동으로 스케줄을 시작하는 일반 모드(`StartDoutSchedule`)로 되돌리려면 `DisableDoutButtonSchedules`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnableDoutButtonSchedules](https://psychtoolbox.org/docs/Datapixx-EnableDoutButtonSchedules) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisableDoutButtonSchedules')](Datapixx-DisableDoutButtonSchedules.md), [Datapixx('SetDoutSchedule')](Datapixx-SetDoutSchedule.md), [Datapixx('StartDoutSchedule')](Datapixx-StartDoutSchedule.md), [Datapixx('GetDoutStatus')](Datapixx-GetDoutStatus.md)</sub>
