# Eyelink('ReadTime') — 트래커 시간 요청 응답 읽기

> 📘 원문 번역본: [Eyelink('ReadTime') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-ReadTime.md)

앞서 보낸 `Eyelink('RequestTime')` 요청에 대해 트래커가 응답한 시간을 확인합니다.

## 자주 쓰는 예시

```matlab
Eyelink('RequestTime');
WaitSecs(0.05);
trackerTime = Eyelink('ReadTime');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `time` *(반환)* | 트래커 응답 시간(응답이 아직 도착하지 않으면 `0`, 선택 반환값) | — |

## 주의할 점

- 단독으로 호출하지 않고 먼저 `Eyelink('RequestTime')`으로 시간 갱신 요청을 보낸 뒤 응답을 확인합니다.
- 현재 트래커 시간이나 PC와의 시계 차이를 바로 읽을 때는 `Eyelink('TrackerTime')`과 `Eyelink('TimeOffset')`을 함께 활용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-ReadTime](https://psychtoolbox.org/docs/Eyelink-ReadTime) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('RequestTime')](Eyelink-RequestTime.md), [Eyelink('TrackerTime')](Eyelink-TrackerTime.md), [Eyelink('TimeOffset')](Eyelink-TimeOffset.md)</sub>
