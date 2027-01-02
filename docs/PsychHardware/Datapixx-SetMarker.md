# Datapixx('SetMarker') — 현재 시간을 마커 레지스터에 래치

> 📘 원문 번역본: [Datapixx('SetMarker') — 원문 충실 번역](../../docs-full-ko/PsychHardware/Datapixx-SetMarker.md)

현재 Datapixx 시간 값을 마커 레지스터에 고정(래치)하도록 로컬 레지스터 캐시에 예약합니다.

## 자주 쓰는 예시

```matlab
Datapixx('SetMarker');                % 마커 시간 래치 예약
Datapixx('RegWrVideoSync');           % 다음 수직 동기 펄스 시점에 기록
onsetTime = Datapixx('GetMarker');    % 기록된 시간 태그 조회
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(없음)* | 이 명령은 입력 인자와 반환값이 없습니다 | — |

## 주의할 점

- 직후에 `RegWrVideoSync`나 `RegWrPixelSync`를 호출하면 비디오 자극 시작 시점(stimulus onset)의 시간 태그를 마이크로초 정밀도로 래치할 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/Datapixx-SetMarker](https://psychtoolbox.org/docs/Datapixx-SetMarker) · 확인: 2026-12-23 · 관련: [Datapixx](Datapixx.md), [Datapixx('GetMarker')](Datapixx-GetMarker.md), [Datapixx('RegWrVideoSync')](Datapixx-RegWrVideoSync.md), [Datapixx('RegWrPixelSync')](Datapixx-RegWrPixelSync.md)</sub>
