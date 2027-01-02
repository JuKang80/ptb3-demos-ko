# Datapixx('DisablePropixxTScope') — PROPixx T-Scope 서브시스템 끄기

> 📘 원문 번역본: [Datapixx('DisablePropixxTScope') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-DisablePropixxTScope.md)

PROPixx의 초고속 T-Scope(순간노출) 서브시스템을 종료하고 일반 비디오 영상 표시 모드로 되돌리는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
% ... T-Scope 초고속 자극 제시 실행 ...
Datapixx('DisablePropixxTScope');   % T-Scope 종료 및 일반 영상 복원(내부 RegWrRd 포함)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(추가 인자 없음)* | 명령 문자열 `'DisablePropixxTScope'`만 전달 | — |

## 주의할 점

- 이 명령은 내부적으로 `RegWrRd`를 자동으로 호출하므로 별도 레지스터 쓰기 없이 즉시 하드웨어에 반영됩니다.
- 전체 10kHz T-Scope 구성 및 해제 절차는 `Propixx10kHzTScopeDemo.m` 예제를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-DisablePropixxTScope](https://psychtoolbox.org/docs/Datapixx-DisablePropixxTScope) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('EnablePropixxTScope')](Datapixx-EnablePropixxTScope.md), [Datapixx('DisablePropixxTScopePrepRequest')](Datapixx-DisablePropixxTScopePrepRequest.md), [Datapixx('RegWrRd')](Datapixx-RegWrRd.md)</sub>
