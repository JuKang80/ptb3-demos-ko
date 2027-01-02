# Datapixx('IsDatapixx2') — DATAPixx2 여부 조회

> 📘 원문 번역본: [Datapixx('IsDatapixx2') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-IsDatapixx2.md)

현재 연결된 장치가 DATAPixx2 디지털 비디오 드라이버인지 확인하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
isDp2 = Datapixx('IsDatapixx2');  % DATAPixx2이면 0이 아닌 값
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `isDatapixx2` *(반환)* | DATAPixx2 디지털 비디오 드라이버이면 `0`이 아닌 값, 아니면 `0` | — |

## 주의할 점

- 연결된 VPixx 하드웨어 모델에 따라 실험 코드를 분기할 때 `IsDatapixx`, `IsViewpixx`, `IsPropixx` 등과 함께 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-IsDatapixx2](https://psychtoolbox.org/docs/Datapixx-IsDatapixx2) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('IsDatapixx')](Datapixx-IsDatapixx.md), [Datapixx('IsViewpixx')](Datapixx-IsViewpixx.md), [Datapixx('IsViewpixx3D')](Datapixx-IsViewpixx3D.md), [Datapixx('IsPropixxCtrl')](Datapixx-IsPropixxCtrl.md), [Datapixx('IsPropixx')](Datapixx-IsPropixx.md)</sub>
