# Datapixx('EnablePropixxLampLed') — PROPixx LED 광원 켜기

> 📘 원문 번역본: [Datapixx('EnablePropixxLampLed') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnablePropixxLampLed.md)

PROPixx 프로젝터의 LED 광원을 켜서 투사 출력을 활성화하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnablePropixxLampLed');  % PROPixx LED 광원 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnablePropixxLampLed'`만 전달 | — |

## 주의할 점

- 실험 중 광원을 잠시 차단해야 할 때는 `DisablePropixxLampLed`로 끌 수 있습니다.
- 호출 후 `RegWrRd`를 실행해야 프로젝터에 즉시 반영됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnablePropixxLampLed](https://psychtoolbox.org/docs/Datapixx-EnablePropixxLampLed) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisablePropixxLampLed')](Datapixx-DisablePropixxLampLed.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
