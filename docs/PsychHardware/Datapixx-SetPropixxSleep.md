# Datapixx('SetPropixxSleep') — PROPixx 절전 모드

> 📘 원문 번역본: [Datapixx('SetPropixxSleep') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetPropixxSleep.md)

PROPixx를 에너지 절약 수면 모드로 전환합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetPropixxSleep');
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 다시 깨우려면 `SetPropixxAwake`를 호출하며, 현재 상태는 `IsPropixxAwake`로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetPropixxSleep](https://psychtoolbox.org/docs/Datapixx-SetPropixxSleep) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetPropixxAwake')](Datapixx-SetPropixxAwake.md), [Datapixx('IsPropixxAwake')](Datapixx-IsPropixxAwake.md)</sub>
