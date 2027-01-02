# Datapixx('EnablePropixxCeilingMount') — PROPixx 천장 마운트 반전 켜기

> 📘 원문 번역본: [Datapixx('EnablePropixxCeilingMount') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnablePropixxCeilingMount.md)

천장에 거꾸로 설치된 PROPixx 프로젝터에서 투사 이미지를 가로·세로(180도)로 뒤집어 정상 방향으로 보이게 하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnablePropixxCeilingMount');  % PROPixx 이미지 가로·세로 반전 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnablePropixxCeilingMount'`만 전달 | — |

## 주의할 점

- 후면 투사 스크린용 좌우 반전이 추가로 필요하면 `EnablePropixxRearProjection`을 함께 설정합니다.
- 호출 후 `RegWrRd`를 실행해야 프로젝터에 즉시 적용됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnablePropixxCeilingMount](https://psychtoolbox.org/docs/Datapixx-EnablePropixxCeilingMount) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisablePropixxCeilingMount')](Datapixx-DisablePropixxCeilingMount.md), [Datapixx('EnablePropixxRearProjection')](Datapixx-EnablePropixxRearProjection.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
