# Datapixx('SetDinDataDirection') — 디지털 입력 방향 설정

> 📘 원문 번역본: [Datapixx('SetDinDataDirection') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetDinDataDirection.md)

DIN 핀의 입출력 방향을 설정해 최대 3.3V 출력으로 구동할 비트를 지정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetDinDataDirection', hex2dec('0000FF'));  % 하위 8비트 DIN 핀을 출력으로 전환
Datapixx('SetDinDataOut', 1);                        % 출력 핀에 값 구동
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `directionMask` | 출력으로 전환할 비트를 `1`로 세운 비트마스크 | 필수 |

## 주의할 점

- DIN은 기본이 디지털 입력이며, `directionMask`에 세운 비트만 최대 3.3V 출력 구동용으로 방향이 바뀝니다. 예시는 `DatapixxSimonGame`, `DatapixxDin*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetDinDataDirection](https://psychtoolbox.org/docs/Datapixx-SetDinDataDirection) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDinDataOut')](Datapixx-SetDinDataOut.md), [Datapixx('GetDinStatus')](Datapixx-GetDinStatus.md)</sub>
