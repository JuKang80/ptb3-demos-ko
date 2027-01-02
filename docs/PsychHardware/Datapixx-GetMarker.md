# Datapixx('GetMarker') — 마지막 SetMarker 시각 조회

> 📘 원문 번역본: [Datapixx('GetMarker') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-GetMarker.md)

`SetMarker`가 마지막으로 실행된 시각을 배정밀도(double) 초 단위로 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetMarker');                   % 자극 제시 시점 마커 기록 예약
Datapixx('RegWrRdVideoSync');            % 다음 비디오 동기 시점에 마커 기록
stimulusOnset = Datapixx('GetMarker');   % 마커 시각(초) 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `marker` *(반환)* | 마지막 `SetMarker` 실행 시각(배정밀도 초, Datapixx 전원 기준) | — |

## 주의할 점

- 반환 시각은 `GetTime`, `ReadDinLog`, `ReadTouchpixxLog`의 타임태그와 동일한 Datapixx 하드웨어 시계 기준입니다.
- 반응 시간은 로그 타임태그에서 `GetMarker` 값을 빼서 호스트-장치 시계 오차 없이 정밀하게 계산합니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-GetMarker](https://psychtoolbox.org/docs/Datapixx-GetMarker) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('SetMarker')](Datapixx-SetMarker.md), [Datapixx('GetTime')](Datapixx-GetTime.md), [Datapixx('ReadDinLog')](Datapixx-ReadDinLog.md)</sub>
