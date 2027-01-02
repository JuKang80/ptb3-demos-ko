# Datapixx('IsPropixxAwake') — PROPixx 절전 해제 상태 확인

> 📘 원문 번역본: [Datapixx('IsPropixxAwake') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-IsPropixxAwake.md)

PROPixx 프로젝터가 절전 모드가 아닌 활성(깨어 있는) 상태인지 확인하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('RegWrRd');
isAwake = Datapixx('IsPropixxAwake');  % 깨어 있으면 0이 아닌 값
if ~isAwake
    Datapixx('SetPropixxAwake');
    Datapixx('RegWrRd');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `isAwake` *(반환)* | PROPixx가 깨어 있으면 `0`이 아닌 값, 절전 상태이면 `0` | — |

## 주의할 점

- 프로젝터를 깨우거나 절전 상태로 전환하려면 `SetPropixxAwake`, `SetPropixxSleep`을 사용합니다.
- 최신 상태를 확인하려면 직전에 `RegWrRd`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-IsPropixxAwake](https://psychtoolbox.org/docs/Datapixx-IsPropixxAwake) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetPropixxAwake')](Datapixx-SetPropixxAwake.md), [Datapixx('SetPropixxSleep')](Datapixx-SetPropixxSleep.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
