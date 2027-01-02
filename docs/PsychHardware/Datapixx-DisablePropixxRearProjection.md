# Datapixx('DisablePropixxRearProjection') — PROPixx 후면 투사 반전 끄기

> 📘 원문 번역본: [Datapixx('DisablePropixxRearProjection') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisablePropixxRearProjection.md)

PROPixx 프로젝터의 후면 투사 모드를 꺼서 투사 이미지의 좌우 반전을 해제하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisablePropixxRearProjection');  % 후면 투사(좌우 반전) 끄기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisablePropixxRearProjection'`만 전달 | — |

## 주의할 점

- 스크린 앞쪽에서 투사하는 일반 전면 투사 구성으로 되돌릴 때 사용하며, 상하·좌우 반전(천장 설치)은 `EnablePropixxCeilingMount`/`DisablePropixxCeilingMount`로 따로 제어합니다.
- 호출 후 `RegWrRd`를 실행해야 즉시 적용됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisablePropixxRearProjection](https://psychtoolbox.org/docs/Datapixx-DisablePropixxRearProjection) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxRearProjection')](Datapixx-EnablePropixxRearProjection.md), [Datapixx('EnablePropixxCeilingMount')](Datapixx-EnablePropixxCeilingMount.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
