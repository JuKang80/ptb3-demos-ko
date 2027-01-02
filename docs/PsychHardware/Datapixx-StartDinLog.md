# Datapixx('StartDinLog') — 디지털 입력 전이 로깅 시작

> 📘 원문 번역본: [Datapixx('StartDinLog') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-StartDinLog.md)

디지털 입력 비트 0~15의 상승·하강 에지 전이와 타임태그 기록을 시작하도록 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetDinLog');     % 로그 버퍼 초기화
Datapixx('StartDinLog');   % 전이 로깅 시작 예약
Datapixx('RegWrRd');       % 실제 하드웨어 로깅 개시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 버튼 박스 반응을 모니터링하는 데 가장 적합하며, 전이가 감지될 때마다 타임태그와 새 디지털 입력 상태를 로그에 추가합니다. 실제 로깅은 다음 `RegWr*` 명령으로 시작됩니다.
- 첫 `StartDinLog` 전에 반드시 `SetDinLog`로 로그를 초기화·비워야 하며, 이후에는 `StartDinLog`와 `StopDinLog`를 반복 호출해 로깅을 켜고 끌 수 있습니다. 예제는 `DatapixxSimonGame`, `DatapixxDin*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-StartDinLog](https://psychtoolbox.org/docs/Datapixx-StartDinLog) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnableDinDebounce')](Datapixx-EnableDinDebounce.md), [Datapixx('SetDinLog')](Datapixx-SetDinLog.md), [Datapixx('StopDinLog')](Datapixx-StopDinLog.md), [Datapixx('GetDinStatus')](Datapixx-GetDinStatus.md), [Datapixx('ReadDinLog')](Datapixx-ReadDinLog.md)</sub>
