# Datapixx('DisablePropixxTScopeQuad') — PROPixx T-Scope Quad 모드 끄기

> 📘 원문 번역본: [Datapixx('DisablePropixxTScopeQuad') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisablePropixxTScopeQuad.md)

PROPixx T-Scope의 4분할(Quad) 제시 모드를 꺼서 전체 이미지를 한 번에 제시하도록 되돌리는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisablePropixxTScopeQuad');  % T-Scope Quad 모드 해제(전체 이미지 1회 제시)
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisablePropixxTScopeQuad'`만 전달 | — |

## 주의할 점

- 설정 변경 후 `RegWrRd`를 호출해야 하드웨어에 적용됩니다.
- Quad 모드 전환 및 전체 구성 예제는 `PROPixxGCDDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisablePropixxTScopeQuad](https://psychtoolbox.org/docs/Datapixx-DisablePropixxTScopeQuad) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxTScopeQuad')](Datapixx-EnablePropixxTScopeQuad.md), [Datapixx('DisablePropixxTScope')](Datapixx-DisablePropixxTScope.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
