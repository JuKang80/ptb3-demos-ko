# Datapixx('DisablePropixxTScopePrepRequest') — PROPixx T-Scope 현재 페이지 종료

> 📘 원문 번역본: [Datapixx('DisablePropixxTScopePrepRequest') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisablePropixxTScopePrepRequest.md)

PROPixx의 현재 페이지에서 진행 중인 T-Scope(순간노출) 영상 준비·표시 요청을 종료하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('DisablePropixxTScopePrepRequest');  % 현재 페이지의 T-Scope 영상 종료
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisablePropixxTScopePrepRequest'`만 전달 | — |

## 주의할 점

- T-Scope 서브시스템 전체를 끄고 일반 영상 출력으로 돌아가려면 `DisablePropixxTScope`를 함께 호출합니다.
- 구체적인 호출 순서는 `Propixx10kHzTScopeDemo.m` 예제를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisablePropixxTScopePrepRequest](https://psychtoolbox.org/docs/Datapixx-DisablePropixxTScopePrepRequest) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxTScopePrepRequest')](Datapixx-EnablePropixxTScopePrepRequest.md), [Datapixx('DisablePropixxTScope')](Datapixx-DisablePropixxTScope.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
