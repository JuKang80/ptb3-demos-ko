# Datapixx('ReadDinLog') — 디지털 입력 전이 로그 읽기

> 📘 원문 번역본: [Datapixx('ReadDinLog') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-ReadDinLog.md)

Datapixx 내부 로그 버퍼에 기록된 디지털 입력(DIN 0~15) 상태 전이 값과 타임태그를 로컬 호스트로 올려받는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
[dinEvents, eventTimes, underflow] = Datapixx('ReadDinLog');
reactionTime = eventTimes - Datapixx('GetMarker');  % 자극 기준 반응 시간(초)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `numFrames` | 읽어올 로그 프레임 수(`GetDinStatus`의 `newLogFrames` 이하) | 남은 로그 전부 반환 |
| `logData` *(반환)* | 전이 이후 DIN 0~15 상태를 담은 부호 없는 정수 행 벡터 | — |
| `logTimetags` *(반환)* | 각 전이 발생 시각의 행 벡터(전원 기준 배정밀도 초) | — |
| `underflow` *(반환)* | `newLogFrames`보다 많이 읽어 언더플로가 발생하면 `1` | — |

## 주의할 점

- 자극 제시 시점에 `SetMarker`를 실행해 두면 `logTimetags - Datapixx('GetMarker')`로 마이크로초 정밀도의 반응 시간을 계산할 수 있습니다.
- `newLogFrames`를 초과해 읽으면 `underflow`가 `1`이 되고 로그 데이터에 오류가 생기며 `GetDinStatus`의 `numLogUnderflows`가 증가합니다(예제: `DatapixxSimonGame`, `DatapixxDin*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-ReadDinLog](https://psychtoolbox.org/docs/Datapixx-ReadDinLog) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDinLog')](Datapixx-SetDinLog.md), [Datapixx('StartDinLog')](Datapixx-StartDinLog.md), [Datapixx('StopDinLog')](Datapixx-StopDinLog.md), [Datapixx('GetDinStatus')](Datapixx-GetDinStatus.md)</sub>
