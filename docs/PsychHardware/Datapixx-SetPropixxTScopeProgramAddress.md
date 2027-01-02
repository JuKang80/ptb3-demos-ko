# Datapixx('SetPropixxTScopeProgramAddress') — T-Scope 프로그램 주소 설정

> 📘 원문 번역본: [Datapixx('SetPropixxTScopeProgramAddress') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetPropixxTScopeProgramAddress.md)

세 번째 T-Scope 모드(`mode=2`)가 이미지를 제시할 때 사용할 프로그램의 시작 주소를 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetPropixxTScopeProgramAddress', 0);   % 0번 주소의 T-Scope 프로그램 선택
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `addr` | 실행할 T-Scope 프로그램 주소(`0`~`1024`) | `0` |

## 주의할 점

- `addr`은 `0`부터 `1024` 사이의 값으로 지정합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetPropixxTScopeProgramAddress](https://psychtoolbox.org/docs/Datapixx-SetPropixxTScopeProgramAddress) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetPropixxTScopeMode')](Datapixx-SetPropixxTScopeMode.md), [Datapixx('SetPropixxTScopeProgram')](Datapixx-SetPropixxTScopeProgram.md)</sub>
