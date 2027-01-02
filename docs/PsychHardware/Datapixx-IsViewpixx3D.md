# Datapixx('IsViewpixx3D') — VIEWPixx/3D 내장 여부 조회

> 📘 원문 번역본: [Datapixx('IsViewpixx3D') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-IsViewpixx3D.md)

DATAPixx가 VIEWPixx/3D 디스플레이에 내장되어 있는지 확인하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
if Datapixx('IsViewpixx3D')
    Datapixx('EnableVideoLcd3D60Hz');  % VIEWPixx/3D 전용 기능 활성화
    Datapixx('RegWrRd');
end
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `isViewpixx3D` *(반환)* | VIEWPixx/3D에 내장되어 있으면 `0`이 아닌 값, 아니면 `0` | — |

## 주의할 점

- 일반 VIEWPixx와 VIEWPixx/3D를 모두 포함해 판별하려면 `IsViewpixx`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-IsViewpixx3D](https://psychtoolbox.org/docs/Datapixx-IsViewpixx3D) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('IsDatapixx')](Datapixx-IsDatapixx.md), [Datapixx('IsDatapixx2')](Datapixx-IsDatapixx2.md), [Datapixx('IsViewpixx')](Datapixx-IsViewpixx.md), [Datapixx('IsPropixxCtrl')](Datapixx-IsPropixxCtrl.md), [Datapixx('IsPropixx')](Datapixx-IsPropixx.md)</sub>
