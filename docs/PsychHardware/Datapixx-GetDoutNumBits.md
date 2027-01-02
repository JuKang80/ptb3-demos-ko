# Datapixx('GetDoutNumBits') — 디지털 출력 비트 수 조회

> 📘 원문 번역본: [Datapixx('GetDoutNumBits') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetDoutNumBits.md)

연결된 Datapixx 장치의 디지털 출력(DOUT) 비트 수를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
numDoutBits = Datapixx('GetDoutNumBits');  % 디지털 출력 비트 수 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `doutNumBits` *(반환)* | 장치에 탑재된 디지털 출력 비트 수 | — |

## 주의할 점

- 표준 Datapixx는 디지털 출력 24비트를 제공하며, 그중 16비트는 정밀 디지털 파형 출력을 위해 최대 1MHz로 스케줄할 수 있습니다.
- 아이트래커·EEG 등 외부 장비에 정밀 TTL 트리거를 보낼 때 활용하며, 예제는 `DatapixxDout*Demo` 파일들을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetDoutNumBits](https://psychtoolbox.org/docs/Datapixx-GetDoutNumBits) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDoutValues')](Datapixx-SetDoutValues.md), [Datapixx('SetDoutSchedule')](Datapixx-SetDoutSchedule.md), [Datapixx('GetDoutValues')](Datapixx-GetDoutValues.md)</sub>
