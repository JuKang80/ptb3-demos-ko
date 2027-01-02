# Datapixx('SetPropixx3DCrosstalkRL') — PROPixx 3D 오른쪽→왼쪽 크로스토크 설정

> 📘 원문 번역본: [Datapixx('SetPropixx3DCrosstalkRL') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetPropixx3DCrosstalkRL.md)

PROPixx 3D에서 왼쪽 눈 이미지에서 뺄 오른쪽 눈 이미지의 크로스토크 비율을 설정합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetPropixx3DCrosstalkRL', 0.05);   % 오른쪽→왼쪽 크로스토크 5% 보정
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `crosstalk` | 왼쪽 눈 이미지에서 뺄 오른쪽 눈 이미지 비율(`0`~`1`) | 필수 |

## 주의할 점

- 시퀀서 모드 `RB3D`에서만 동작합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetPropixx3DCrosstalkRL](https://psychtoolbox.org/docs/Datapixx-SetPropixx3DCrosstalkRL) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetPropixx3DCrosstalkLR')](Datapixx-SetPropixx3DCrosstalkLR.md), [Datapixx('SetPropixx3DCrosstalk')](Datapixx-SetPropixx3DCrosstalk.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md)</sub>
