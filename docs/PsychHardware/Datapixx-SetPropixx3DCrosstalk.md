# Datapixx('SetPropixx3DCrosstalk') — PROPixx 3D 양안 크로스토크 설정

> 📘 원문 번역본: [Datapixx('SetPropixx3DCrosstalk') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetPropixx3DCrosstalk.md)

PROPixx 3D에서 관측된 왼쪽·오른쪽 눈 크로스토크 비율을 설정해 반대쪽 눈 이미지에서 해당 비율만큼 빼 줍니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetPropixx3DCrosstalk', 0.05);   % 양안 크로스토크 5% 보정
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `crosstalk` | 반대쪽 눈 이미지에서 뺄 크로스토크 비율(`0`~`1`) | 필수 |

## 주의할 점

- 시퀀서 모드 `RB3D`에서만 동작합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetPropixx3DCrosstalk](https://psychtoolbox.org/docs/Datapixx-SetPropixx3DCrosstalk) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetPropixx3DCrosstalkLR')](Datapixx-SetPropixx3DCrosstalkLR.md), [Datapixx('SetPropixx3DCrosstalkRL')](Datapixx-SetPropixx3DCrosstalkRL.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md)</sub>
