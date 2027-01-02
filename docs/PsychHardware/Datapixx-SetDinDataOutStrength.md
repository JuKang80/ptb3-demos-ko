# Datapixx('SetDinDataOutStrength') — 디지털 입력 핀 출력 구동 강도 설정

> 📘 원문 번역본: [Datapixx('SetDinDataOutStrength') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetDinDataOutStrength.md)

출력으로 전환된 DIN 핀(최대 3.3V)의 출력 구동 강도를 0~1 범위로 대략 조절합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetDinDataOutStrength', 0.5);   % 반응 버튼 LED 밝기 등 구동 강도를 절반으로 설정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `strength` | 출력 구동 강도(`0`~`1`, 실제 하드웨어는 최대 강도의 `1/16` 단위로 조절) | 필수 |

## 주의할 점

- 불이 들어오는 반응 버튼의 밝기 조절 등에 활용합니다. 출력으로 쓰려면 `SetDinDataDirection`으로 먼저 방향을 전환해야 합니다. 예시는 `DatapixxDin*Demo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetDinDataOutStrength](https://psychtoolbox.org/docs/Datapixx-SetDinDataOutStrength) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDinDataDirection')](Datapixx-SetDinDataDirection.md), [Datapixx('SetDinDataOut')](Datapixx-SetDinDataOut.md), [Datapixx('GetDinStatus')](Datapixx-GetDinStatus.md)</sub>
