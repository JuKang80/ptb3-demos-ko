# Datapixx('SetPropixxAwake') — PROPixx 절전 해제

> 📘 원문 번역본: [Datapixx('SetPropixxAwake') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetPropixxAwake.md)

PROPixx를 에너지 절약 수면 모드에서 깨웁니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetPropixxAwake');
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 현재 수면/각성 상태는 `IsPropixxAwake`로 확인할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetPropixxAwake](https://psychtoolbox.org/docs/Datapixx-SetPropixxAwake) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetPropixxSleep')](Datapixx-SetPropixxSleep.md), [Datapixx('IsPropixxAwake')](Datapixx-IsPropixxAwake.md)</sub>
