# Datapixx('EnablePropixxRearProjection') — PROPixx 후면 투사 반전 켜기

> 📘 원문 번역본: [Datapixx('EnablePropixxRearProjection') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnablePropixxRearProjection.md)

후면 투사 스크린 환경에 맞춰 PROPixx 투사 이미지를 좌우(가로)로 뒤집는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnablePropixxRearProjection');  % PROPixx 이미지 좌우 반전 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnablePropixxRearProjection'`만 전달 | — |

## 주의할 점

- 천장에 거꾸로 설치된 PROPixx의 180도 회전이 함께 필요하면 `EnablePropixxCeilingMount`를 병행합니다.
- 호출 후 `RegWrRd`를 실행해야 프로젝터에 즉시 적용됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnablePropixxRearProjection](https://psychtoolbox.org/docs/Datapixx-EnablePropixxRearProjection) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisablePropixxRearProjection')](Datapixx-DisablePropixxRearProjection.md), [Datapixx('EnablePropixxCeilingMount')](Datapixx-EnablePropixxCeilingMount.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
