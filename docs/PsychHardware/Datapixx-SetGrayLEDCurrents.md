# Datapixx('SetGrayLEDCurrents') — PROPixx 그레이스케일 교정 전류 불러오기

> 📘 원문 번역본: [Datapixx('SetGrayLEDCurrents') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetGrayLEDCurrents.md)

그레이스케일 모드로 교정해 둔 PROPixx의 LED 전류 교정값을 불러옵니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetGrayLEDCurrents');      % 기본 교정값(index=0) 불러오기
Datapixx('SetGrayLEDCurrents', 1);   % 1번 교정값 불러오기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `index` | 불러올 교정 슬롯 번호(`0` 또는 `1`) | `0` |

## 주의할 점

- TScope 모드와 RB3D, QUAD12X, GREY720, GREY3X 시퀀서에서 동작합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetGrayLEDCurrents](https://psychtoolbox.org/docs/Datapixx-SetGrayLEDCurrents) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetPropixxDlpSequenceProgram')](Datapixx-SetPropixxDlpSequenceProgram.md)</sub>
