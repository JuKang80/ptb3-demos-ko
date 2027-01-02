# Datapixx('IsPropixxCtrl') — PROPixx 컨트롤러 내장 여부 조회

> 📘 원문 번역본: [Datapixx('IsPropixxCtrl') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-IsPropixxCtrl.md)

DATAPixx가 PROPixx 컨트롤러에 내장되어 있는지 확인하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
isCtrl = Datapixx('IsPropixxCtrl');  % PROPixx 컨트롤러 내장 시 0이 아닌 값
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `isPropixxCtrl` *(반환)* | PROPixx 컨트롤러에 내장된 DATAPixx이면 `0`이 아닌 값, 아니면 `0` | — |

## 주의할 점

- PROPixx 프로젝터 본체 자체를 구분할 때는 `IsPropixx`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-IsPropixxCtrl](https://psychtoolbox.org/docs/Datapixx-IsPropixxCtrl) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('IsDatapixx')](Datapixx-IsDatapixx.md), [Datapixx('IsDatapixx2')](Datapixx-IsDatapixx2.md), [Datapixx('IsViewpixx')](Datapixx-IsViewpixx.md), [Datapixx('IsViewpixx3D')](Datapixx-IsViewpixx3D.md), [Datapixx('IsPropixx')](Datapixx-IsPropixx.md)</sub>
