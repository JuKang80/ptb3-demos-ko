# Eyelink('TimeOffset') — 트래커와 디스플레이 PC 시계 차이 조회

> 📘 원문 번역본: [Eyelink('TimeOffset') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Eyelink-TimeOffset.md)

EyeLink 트래커 시계와 Display PC 시계 사이의 오프셋을 밀리초(ms) 단위로 반환합니다.

## 자주 쓰는 예시

```matlab
offsetMs = Eyelink('TimeOffset');
fprintf('시계 차이: %.2f ms\n', offsetMs);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `offset` *(반환)* | 트래커 시간과 Display PC 시간의 차이(밀리초, 선택 반환값) | — |

## 주의할 점

- 두 PC의 시계 기준을 정렬하거나 지연 시간을 진단할 때 `Eyelink('TrackerTime')`, `Eyelink('RequestTime')`과 함께 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/Eyelink-TimeOffset](https://psychtoolbox.org/docs/Eyelink-TimeOffset) · 확인: 2026-12-23 · 관련: [Eyelink](Eyelink.md), [Eyelink('TrackerTime')](Eyelink-TrackerTime.md), [Eyelink('RequestTime')](Eyelink-RequestTime.md), [Eyelink('ReadTime')](Eyelink-ReadTime.md)</sub>
