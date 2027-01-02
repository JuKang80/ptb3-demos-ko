# Datapixx('DisablePropixxCeilingMount') — PROPixx 천장 마운트 반전 끄기

> 📘 원문 번역본: [Datapixx('DisablePropixxCeilingMount') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisablePropixxCeilingMount.md)

PROPixx 프로젝터의 천장 마운트 모드를 꺼서 투사 이미지의 가로·세로 반전을 해제하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisablePropixxCeilingMount');  % 천장 마운트(상하·좌우 반전) 끄기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisablePropixxCeilingMount'`만 전달 | — |

## 주의할 점

- PROPixx를 테이블 위 정방향으로 설치했을 때 사용하며, 후면 투사용 가로 반전만 따로 제어하려면 `EnablePropixxRearProjection`/`DisablePropixxRearProjection`을 사용합니다.
- 호출 후 `RegWrRd`를 실행해야 프로젝터에 즉시 반영됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisablePropixxCeilingMount](https://psychtoolbox.org/docs/Datapixx-DisablePropixxCeilingMount) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxCeilingMount')](Datapixx-EnablePropixxCeilingMount.md), [Datapixx('EnablePropixxRearProjection')](Datapixx-EnablePropixxRearProjection.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
