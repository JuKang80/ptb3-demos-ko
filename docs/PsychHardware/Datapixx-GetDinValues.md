# Datapixx('GetDinValues') — 디지털 입력 24비트 값 조회

> 📘 원문 번역본: [Datapixx('GetDinValues') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetDinValues.md)

디지털 입력(DIN) 24비트의 현재 상태를 정수 비트마스크로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');                  % 최신 DIN 상태를 캐시로 읽어오기
dinValues = Datapixx('GetDinValues'); % 24비트 디지털 입력 값 조회
bit0State = bitand(dinValues, 1);     % 0번 비트 상태 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dinValues` *(반환)* | 디지털 입력 비트 24개의 현재 값 | — |

## 주의할 점

- 로컬 레지스터 캐시를 읽으므로 실시간 핀 상태를 확인하려면 반드시 직전에 `RegWrRd`를 호출합니다.
- 버튼 누름처럼 짧은 펄스나 정확한 반응 시간을 기록하려면 폴링 대신 `SetDinLog`·`ReadDinLog` 로깅을 사용합니다(예제: `DatapixxDin*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetDinValues](https://psychtoolbox.org/docs/Datapixx-GetDinValues) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetDinNumBits')](Datapixx-GetDinNumBits.md), [Datapixx('EnableDoutDinLoopback')](Datapixx-EnableDoutDinLoopback.md), [Datapixx('SetDinDataDirection')](Datapixx-SetDinDataDirection.md), [Datapixx('SetDinLog')](Datapixx-SetDinLog.md)</sub>
