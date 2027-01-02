# Datapixx('EnablePropixxTScope') — PROPixx T-Scope 서브시스템 켜기

> 📘 원문 번역본: [Datapixx('EnablePropixxTScope') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnablePropixxTScope.md)

초고속 자극 제시용 PROPixx T-Scope 서브시스템을 켜는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
Datapixx('EnablePropixxTScope');  % T-Scope 모드 진입(내부적으로 RegWrRd 포함)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnablePropixxTScope'`만 전달 | — |

## 주의할 점

- T-Scope를 켜면 일반 비디오 입력 영상의 정상 표시가 중단되며, 정상 출력으로 돌아가려면 `DisablePropixxTScope`를 호출합니다.
- 내부적으로 `RegWrRd` 호출이 포함되어 있어 별도로 `RegWrRd`를 호출하지 않아도 적용됩니다(예제: `Propixx10kHzTScopeDemo.m`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnablePropixxTScope](https://psychtoolbox.org/docs/Datapixx-EnablePropixxTScope) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('DisablePropixxTScope')](Datapixx-DisablePropixxTScope.md), [Datapixx('EnablePropixxTScopePrepRequest')](Datapixx-EnablePropixxTScopePrepRequest.md), [Datapixx('WritePropixxTScopePages')](Datapixx-WritePropixxTScopePages.md), [Datapixx('SetPropixxTScopeSchedule')](Datapixx-SetPropixxTScopeSchedule.md), [Datapixx('StartPropixxTScopeSchedule')](Datapixx-StartPropixxTScopeSchedule.md)</sub>
