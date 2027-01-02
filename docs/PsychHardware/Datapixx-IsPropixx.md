# Datapixx('IsPropixx') — PROPixx 프로젝터 여부 조회

> 📘 원문 번역본: [Datapixx('IsPropixx') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-IsPropixx.md)

현재 연결된 장치가 PROPixx 컨트롤러가 아닌 PROPixx 프로젝터 본체인지 확인하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
isProj = Datapixx('IsPropixx');  % PROPixx 프로젝터이면 0이 아닌 값
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `isPropixx` *(반환)* | PROPixx 프로젝터 본체이면 `0`이 아닌 값, 아니면 `0` | — |

## 주의할 점

- PROPixx 컨트롤러 내장 DATAPixx 여부를 확인하려면 `IsPropixxCtrl`을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-IsPropixx](https://psychtoolbox.org/docs/Datapixx-IsPropixx) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('IsDatapixx')](Datapixx-IsDatapixx.md), [Datapixx('IsDatapixx2')](Datapixx-IsDatapixx2.md), [Datapixx('IsViewpixx')](Datapixx-IsViewpixx.md), [Datapixx('IsViewpixx3D')](Datapixx-IsViewpixx3D.md), [Datapixx('IsPropixxCtrl')](Datapixx-IsPropixxCtrl.md)</sub>
