# Datapixx('GetDinDataOut') — DIN 핀 출력 구동값 조회

> 📘 원문 번역본: [Datapixx('GetDinDataOut') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetDinDataOut.md)

`SetDinDataDirection`으로 출력 모드가 활성화된 디지털 입력(DIN) 핀들에 현재 구동되고 있는 출력 데이터를 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
dinOutBits = Datapixx('GetDinDataOut');  % 출력 활성화된 DIN 핀의 현재 구동값
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `doutValues` *(반환)* | 출력이 활성화된 각 DIN 핀에 구동 중인 비트 값 | — |

## 주의할 점

- DIN 포트는 주로 디지털 입력용이지만 입출력 방향을 반전해 최대 3.3V 출력을 구동할 수 있습니다.
- 방향과 출력값을 설정할 때는 `SetDinDataDirection`, `SetDinDataOut`을 사용합니다(예제: `DatapixxDin*Demo`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetDinDataOut](https://psychtoolbox.org/docs/Datapixx-GetDinDataOut) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetDinDataDirection')](Datapixx-SetDinDataDirection.md), [Datapixx('SetDinDataOut')](Datapixx-SetDinDataOut.md), [Datapixx('GetDinStatus')](Datapixx-GetDinStatus.md)</sub>
