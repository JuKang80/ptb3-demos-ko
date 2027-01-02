# Datapixx('EnablePropixxTScopeQuad') — PROPixx T-Scope Quad 모드 켜기

> 📘 원문 번역본: [Datapixx('EnablePropixxTScopeQuad') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnablePropixxTScopeQuad.md)

PROPixx T-Scope Quad 모드를 켜서 업로드한 이미지의 한 사분면만 한 번에 제시하도록 설정하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnablePropixxTScopeQuad');  % T-Scope 사분면(Quad) 제시 모드 켜기
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnablePropixxTScopeQuad'`만 전달 | — |

## 주의할 점

- 전체 이미지 대신 4분할 사분면 중 하나씩을 고속 제시할 때 사용하며, 해제하려면 `DisablePropixxTScopeQuad`를 호출합니다.
- 호출 후 `RegWrRd`를 실행해야 적용되며, 사용 예제는 `PROPixxGCDDemo.m`을 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnablePropixxTScopeQuad](https://psychtoolbox.org/docs/Datapixx-EnablePropixxTScopeQuad) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisablePropixxTScopeQuad')](Datapixx-DisablePropixxTScopeQuad.md), [Datapixx('EnablePropixxTScope')](Datapixx-EnablePropixxTScope.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
