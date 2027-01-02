# Datapixx('StartDoutSchedule') — 디지털 출력 스케줄 시작

> 📘 원문 번역본: [Datapixx('StartDoutSchedule') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StartDoutSchedule.md)

미리 설정한 디지털 출력 파형 재생 스케줄의 실행을 시작하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetDoutSchedule', 0, 1000, 1000);   % 1kHz, 1000프레임 설정
Datapixx('StartDoutSchedule');
Datapixx('RegWrRd');                          % 실제 하드웨어 스케줄 개시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 실제 하드웨어 스케줄은 다음 `RegWr*` 명령 시점에 시작되며, `SetDoutSchedule`의 `scheduleOnset` 경과 후 첫 파형 샘플이 디지털 출력에 도달합니다.
- `StartDoutSchedule`를 여러 번 호출할 때는 매 호출마다 직전에 `SetDoutSchedule` 호출이 선행해야 합니다. 예제는 `DatapixxDout*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StartDoutSchedule](https://psychtoolbox.org/docs/Datapixx-StartDoutSchedule) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDoutSchedule')](Datapixx-SetDoutSchedule.md), [Datapixx('StopDoutSchedule')](Datapixx-StopDoutSchedule.md), [Datapixx('GetDoutStatus')](Datapixx-GetDoutStatus.md)</sub>
