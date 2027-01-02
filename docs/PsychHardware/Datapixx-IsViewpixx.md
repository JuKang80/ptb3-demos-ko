# Datapixx('IsViewpixx') — VIEWPixx 내장 여부 조회

> 📘 원문 번역본: [Datapixx('IsViewpixx') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-IsViewpixx.md)

DATAPixx가 VIEWPixx 또는 VIEWPixx/3D 디스플레이에 내장되어 있는지 확인하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
isVp = Datapixx('IsViewpixx');  % VIEWPixx 또는 VIEWPixx/3D이면 0이 아닌 값
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `isViewpixx` *(반환)* | VIEWPixx 또는 VIEWPixx/3D에 내장되어 있으면 `0`이 아닌 값, 아니면 `0` | — |

## 주의할 점

- 120Hz 3D 전용 모델인 VIEWPixx/3D만 따로 판별하려면 `IsViewpixx3D`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-IsViewpixx](https://psychtoolbox.org/docs/Datapixx-IsViewpixx) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('IsDatapixx')](Datapixx-IsDatapixx.md), [Datapixx('IsDatapixx2')](Datapixx-IsDatapixx2.md), [Datapixx('IsViewpixx3D')](Datapixx-IsViewpixx3D.md), [Datapixx('IsPropixxCtrl')](Datapixx-IsPropixxCtrl.md), [Datapixx('IsPropixx')](Datapixx-IsPropixx.md)</sub>
