# Eyelink('TrackerTime') — 현재 트래커 시간 조회

> 📘 원문 번역본: [Eyelink('TrackerTime') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-TrackerTime.md)

트래커 애플리케이션이 시작된 이후 경과한 현재 트래커 시간을 초 단위로 반환합니다.

## 자주 쓰는 예시

```matlab
trackerTimeSec = Eyelink('TrackerTime');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `time` *(반환)* | 트래커 애플리케이션 시작 후 경과 시간(초, 선택 반환값) | — |

## 주의할 점

- 반환 단위는 초(second)이며, Display PC 시계와의 차이는 밀리초 단위의 `Eyelink('TimeOffset')`으로 확인합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-TrackerTime](https://psychtoolbox.org/docs/Eyelink-TrackerTime) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('TimeOffset')](Eyelink-TimeOffset.md), [Eyelink('RequestTime')](Eyelink-RequestTime.md), [Eyelink('ReadTime')](Eyelink-ReadTime.md)</sub>
