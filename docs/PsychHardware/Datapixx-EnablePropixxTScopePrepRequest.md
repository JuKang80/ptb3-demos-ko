# Datapixx('EnablePropixxTScopePrepRequest') — PROPixx T-Scope 표지 페이지 불러오기

> 📘 원문 번역본: [Datapixx('EnablePropixxTScopePrepRequest') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-EnablePropixxTScopePrepRequest.md)

현재 비디오 프레임이 끝날 때까지 기다린 뒤 T-Scope 영상의 표지 페이지(cover page)를 불러와 화면에 표시하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('DisablePropixxTScopePrepRequest');
Datapixx('RegWrRd');
Datapixx('EnablePropixxTScopePrepRequest');  % 표지 페이지 불러와 표시
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'EnablePropixxTScopePrepRequest'`만 전달 | — |

## 주의할 점

- T-Scope 하드웨어는 `DisablePropixxTScopePrepRequest` 상태에서 `EnablePropixxTScopePrepRequest`로 넘어가는 전이(transition)를 요구합니다.
- 표지 페이지 로딩 완료 여부는 `GetVideoStatus`의 `propixxTScopePrepAcknowledge` 필드로 확인할 수 있습니다(예제: `Propixx10kHzTScopeDemo.m`).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-EnablePropixxTScopePrepRequest](https://psychtoolbox.org/docs/Datapixx-EnablePropixxTScopePrepRequest) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxTScope')](Datapixx-EnablePropixxTScope.md), [Datapixx('DisablePropixxTScopePrepRequest')](Datapixx-DisablePropixxTScopePrepRequest.md), [Datapixx('WritePropixxTScopePages')](Datapixx-WritePropixxTScopePages.md), [Datapixx('SetPropixxTScopeSchedule')](Datapixx-SetPropixxTScopeSchedule.md), [Datapixx('StartPropixxTScopeSchedule')](Datapixx-StartPropixxTScopeSchedule.md)</sub>
