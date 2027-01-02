# Datapixx('SetDinDataOut') — 디지털 입력 핀 출력값 설정

> 📘 원문 번역본: [Datapixx('SetDinDataOut') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetDinDataOut.md)

출력 방향으로 전환된 DIN 핀에 구동할 논리 값을 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetDinDataDirection', hex2dec('0000FF'));  % 하위 8비트 출력 전환
Datapixx('SetDinDataOut', hex2dec('00000F'));        % 출력 핀 값 지정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `dataOut` | 출력으로 설정된 DIN 핀에 구동할 값 | 필수 |

## 주의할 점

- DIN 핀은 기본적으로 입력이므로, 먼저 `SetDinDataDirection`으로 해당 비트를 출력(최대 3.3V)으로 전환해야 합니다. 예시는 `DatapixxDin*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetDinDataOut](https://psychtoolbox.org/docs/Datapixx-SetDinDataOut) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDinDataDirection')](Datapixx-SetDinDataDirection.md)</sub>
