# Datapixx('SetPropixxTScopeMode') — T-Scope 모드 설정

> 📘 원문 번역본: [Datapixx('SetPropixxTScopeMode') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetPropixxTScopeMode.md)

PROPixx T-Scope의 이미지 제시 모드를 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetPropixxTScopeMode', 2);   % 마이크로코드 프로그램 기반 이미지 시퀀스 모드
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mode` | T-Scope 모드(`0`=DRAM 저장 이진 이미지, `1`=베이스 페이지 단일 비디오 이미지, `2`=올려 둔 프로그램 기반 비디오 이미지 시퀀스) | `0` |

## 주의할 점

- `mode=2`를 사용할 때는 `SetPropixxTScopeProgram`과 `SetPropixxTScopeProgramAddress`로 프로그램과 시작 주소를 지정합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetPropixxTScopeMode](https://psychtoolbox.org/docs/Datapixx-SetPropixxTScopeMode) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetPropixxTScopeProgramAddress')](Datapixx-SetPropixxTScopeProgramAddress.md), [Datapixx('SetPropixxTScopeProgram')](Datapixx-SetPropixxTScopeProgram.md)</sub>
