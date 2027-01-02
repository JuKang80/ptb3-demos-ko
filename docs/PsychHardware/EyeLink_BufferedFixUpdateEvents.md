# EyeLink_BufferedFixUpdateEvents — 버퍼 FIXUPDATE 이벤트 시선 연동 데모

> 📘 원문 번역본: [EyeLink_BufferedFixUpdateEvents — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyeLink_BufferedFixUpdateEvents.md)

EyeLink 버퍼에서 일정 간격(기본 50ms)으로 전달되는 `FIXUPDATE` 이벤트를 읽어 고정 평균 좌표로 시선 연동 점을 갱신하는 데모 스크립트입니다.

## 자주 쓰는 예시

```matlab
Eyelink_BufferedFixUpdateEvents();    % 기본 화면에서 실행
Eyelink_BufferedFixUpdateEvents(1);   % 1번 화면 지정 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | `PsychImaging('OpenWindow', ...)`에 전달할 디스플레이 화면 번호 | `max(Screen('Screens'))` |

## 주의할 점

- `FIXUPDATE` 이벤트(코드 `9`)는 현재 고정 구간의 평균 시선 좌표(`gavx`, `gavy`)와 평균 동공 크기(`ava`)를 50ms 간격으로 제공하며, 스페이스바를 누르면 각 시행이 끝납니다.
- 버퍼 데이터는 `Eyelink('GetNextDataType')`와 `Eyelink('GetFloatData')` 쌍으로 접근합니다(`STARTBLINK=3`, `ENDBLINK=4`, `STARTSACC=5`, `ENDSACC=6`, `STARTFIX=7`, `ENDFIX=8`, `FIXUPDATE=9`, `SAMPLE_TYPE=200`, `MISSING_DATA=-32768`).
- 모든 샘플·이벤트를 누락 없이 받을 필요가 없고 최소 지연 최신 시선 위치만 필요하면 `NewFloatSampleAvailable`/`NewestFloatSample` 쌍을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/EyeLink_BufferedFixUpdateEvents](https://psychtoolbox.org/docs/EyeLink_BufferedFixUpdateEvents) · 확인: 2026-12-24 · 관련: [EyeLink_BufferedEndSacEvents](EyeLink_BufferedEndSacEvents.md), [EyeLink_FixWindowBufferedSamples](EyeLink_FixWindowBufferedSamples.md), [EyeLink_GCFastSamples](EyeLink_GCFastSamples.md), [Eyelink('GetNextDataType')](Eyelink-GetNextDataType.md), [Eyelink('GetFloatData')](Eyelink-GetFloatData.md)</sub>
