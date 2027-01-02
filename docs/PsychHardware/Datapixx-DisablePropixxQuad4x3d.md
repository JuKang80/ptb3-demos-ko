# Datapixx('DisablePropixxQuad4x3d') — PROPixx QUAD4X 3D 편광판 구동 끄기

> 📘 원문 번역본: [Datapixx('DisablePropixxQuad4x3d') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisablePropixxQuad4x3d.md)

QUAD4X(480Hz) 시퀀서와 함께 사용할 때 PROPixx가 3D 편광판(polarizer)을 구동하는 모드를 끄는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisablePropixxQuad4x3d');  % QUAD4X 3D 편광판 구동 비활성화
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisablePropixxQuad4x3d'`만 전달 | — |

## 주의할 점

- 480Hz QUAD4X 3D 편광 실험이 끝난 뒤 일반 2D 투사 모드로 복귀할 때 호출하고 `RegWrRd`로 하드웨어에 반영합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisablePropixxQuad4x3d](https://psychtoolbox.org/docs/Datapixx-DisablePropixxQuad4x3d) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxQuad4x3d')](Datapixx-EnablePropixxQuad4x3d.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
