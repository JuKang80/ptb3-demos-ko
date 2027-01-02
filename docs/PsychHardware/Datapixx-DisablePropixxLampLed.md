# Datapixx('DisablePropixxLampLed') — PROPixx LED 광원 끄기

> 📘 원문 번역본: [Datapixx('DisablePropixxLampLed') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisablePropixxLampLed.md)

PROPixx 프로젝터의 LED 광원을 꺼서 화면 투사를 차단하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisablePropixxLampLed');  % PROPixx LED 광원 끄기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisablePropixxLampLed'`만 전달 | — |

## 주의할 점

- 암실 적응 구간이나 실험 대기 중 투사광을 완전히 차단할 때 유용하며, 다시 켤 때는 `EnablePropixxLampLed`와 `RegWrRd`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisablePropixxLampLed](https://psychtoolbox.org/docs/Datapixx-DisablePropixxLampLed) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxLampLed')](Datapixx-EnablePropixxLampLed.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
