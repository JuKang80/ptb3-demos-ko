# Datapixx('EnablePropixxQuad4x3d') — PROPixx QUAD4X 3D 편광판 구동 켜기

> 📘 원문 번역본: [Datapixx('EnablePropixxQuad4x3d') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnablePropixxQuad4x3d.md)

QUAD4X(480Hz) 시퀀서와 함께 사용할 때 PROPixx가 3D 편광판(polarizer)을 구동하도록 활성화하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnablePropixxQuad4x3d');  % QUAD4X(480Hz) 3D 편광판 구동 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnablePropixxQuad4x3d'`만 전달 | — |

## 주의할 점

- QUAD4X(480Hz) DLP 시퀀서 모드에서 3D 편광판 제어가 필요할 때 사용하며, 해제하려면 `DisablePropixxQuad4x3d`를 호출합니다.
- 호출 후 `RegWrRd`를 실행해야 설정이 프로젝터에 적용됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnablePropixxQuad4x3d](https://psychtoolbox.org/docs/Datapixx-EnablePropixxQuad4x3d) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisablePropixxQuad4x3d')](Datapixx-DisablePropixxQuad4x3d.md), [Datapixx('SetPropixxDlpSequenceProgram')](Datapixx-SetPropixxDlpSequenceProgram.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
