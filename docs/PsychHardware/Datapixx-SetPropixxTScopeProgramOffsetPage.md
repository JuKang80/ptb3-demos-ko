# Datapixx('SetPropixxTScopeProgramOffsetPage') — T-Scope 프로그램 오프셋 설정

> 📘 원문 번역본: [Datapixx('SetPropixxTScopeProgramOffsetPage') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetPropixxTScopeProgramOffsetPage.md)

PROPixx T-Scope 모드에서 사용할 프로그램 페이지 오프셋을 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetPropixxTScopeProgramOffsetPage', 0);   % 오프셋 페이지 0으로 설정
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | T-Scope 모드 오프셋 값(16비트 정수) | 필수 |

## 주의할 점

- 오프셋 값은 16비트 정수로 지정합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetPropixxTScopeProgramOffsetPage](https://psychtoolbox.org/docs/Datapixx-SetPropixxTScopeProgramOffsetPage) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetPropixxTScopeProgramAddress')](Datapixx-SetPropixxTScopeProgramAddress.md)</sub>
