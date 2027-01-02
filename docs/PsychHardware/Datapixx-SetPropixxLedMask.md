# Datapixx('SetPropixxLedMask') — PROPixx LED 마스크 설정

> 📘 원문 번역본: [Datapixx('SetPropixxLedMask') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetPropixxLedMask.md)

비트마스크 값으로 PROPixx의 빨강·초록·파랑 LED 중 끌 색을 선택합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetPropixxLedMask', 0);   % 모든 LED 켜기(기본값)
Datapixx('SetPropixxLedMask', 6);   % 초록·파랑 LED 끄기(빨강만 유지)
Datapixx('RegWrRd');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `mask` | 끌 LED 마스크(`0`=모두 켬, `1`=R 끔, `2`=G 끔, `3`=R·G 끔, `4`=B 끔, `5`=R·B 끔, `6`=G·B 끔, `7`=모두 끔) | `0` |

## 주의할 점

- 값은 **켜는** 비트가 아니라 **끄는** LED를 지정합니다(`0`이 전체 점등, `7`이 전체 소등).

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetPropixxLedMask](https://psychtoolbox.org/docs/Datapixx-SetPropixxLedMask) · 확인: 2026-12-24 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetVideoStatus')](Datapixx-GetVideoStatus.md)</sub>
