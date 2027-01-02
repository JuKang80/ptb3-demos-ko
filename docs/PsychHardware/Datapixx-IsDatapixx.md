# Datapixx('IsDatapixx') — 원조 DATAPixx 여부 조회

> 📘 원문 번역본: [Datapixx('IsDatapixx') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-IsDatapixx.md)

현재 연결된 장치가 원조 DATAPixx CRT 드라이버인지 확인하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('Open');
isOriginal = Datapixx('IsDatapixx');  % 원조 DATAPixx면 0이 아닌 값
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `isDatapixx` *(반환)* | 원조 DATAPixx CRT 드라이버이면 `0`이 아닌 값, 아니면 `0` | — |

## 주의할 점

- DATAPixx2·VIEWPixx·PROPixx 등 모델별 전용 기능을 분기 실행할 때 `IsDatapixx2`, `IsViewpixx`, `IsPropixx` 등과 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-IsDatapixx](https://psychtoolbox.org/docs/Datapixx-IsDatapixx) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('IsDatapixx2')](Datapixx-IsDatapixx2.md), [Datapixx('IsViewpixx')](Datapixx-IsViewpixx.md), [Datapixx('IsViewpixx3D')](Datapixx-IsViewpixx3D.md), [Datapixx('IsPropixxCtrl')](Datapixx-IsPropixxCtrl.md), [Datapixx('IsPropixx')](Datapixx-IsPropixx.md)</sub>
