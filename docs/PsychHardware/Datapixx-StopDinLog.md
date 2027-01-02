# Datapixx('StopDinLog') — 디지털 입력 전이 로깅 중지

> 📘 원문 번역본: [Datapixx('StopDinLog') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StopDinLog.md)

디지털 입력 비트 0~15의 전이 로깅을 중지하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('StopDinLog');
Datapixx('RegWrRd');   % 하드웨어 디지털 입력 로깅 중지
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- `SetDinLog`로 한 번 초기화한 뒤에는 `StartDinLog`와 `StopDinLog`를 반복 호출해 로깅을 켜고 끌 수 있습니다.
- 예제는 `DatapixxDin*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StopDinLog](https://psychtoolbox.org/docs/Datapixx-StopDinLog) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDinLog')](Datapixx-SetDinLog.md), [Datapixx('StartDinLog')](Datapixx-StartDinLog.md)</sub>
