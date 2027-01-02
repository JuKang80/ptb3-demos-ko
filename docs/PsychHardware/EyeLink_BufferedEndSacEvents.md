# EyeLink_BufferedEndSacEvents — 버퍼 도약 종료 이벤트 시선 연동 데모

> 📘 원문 번역본: [EyeLink_BufferedEndSacEvents — 원문 충실 번역](../../docs-full-ko/PsychHardware/EyeLink_BufferedEndSacEvents.md)

EyeLink 버퍼에서 `ENDSACC`(도약 종료) 이벤트를 온라인으로 읽어 빨간 시선 연동 점의 위치를 갱신하는 데모 스크립트입니다.

## 자주 쓰는 예시

```matlab
Eyelink_BufferedEndSacEvents();    % 기본 화면(max(Screen('Screens')))에서 실행
Eyelink_BufferedEndSacEvents(1);   % 1번 화면 지정 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `screenNumber` | `PsychImaging('OpenWindow', ...)`에 전달할 디스플레이 화면 번호 | `max(Screen('Screens'))` |

## 주의할 점

- 각 시행에서 이미지 위에 빨간 시선 연동 점이 표시되며, 탐지된 도약(saccade)의 종료 좌표(`genx`, `geny`)에 따라 위치가 갱신되고 스페이스바를 누르면 시행이 끝납니다.
- 버퍼 데이터는 `Eyelink('GetNextDataType')`와 `Eyelink('GetFloatData')` 쌍으로 읽습니다(코드: `STARTBLINK=3`, `ENDBLINK=4`, `STARTSACC=5`, `ENDSACC=6`, `STARTFIX=7`, `ENDFIX=8`, `FIXUPDATE=9`, `SAMPLE_TYPE=200`, `MISSING_DATA=-32768`).
- 버퍼 이벤트는 속도·가속도 계산 지연이 생기므로 연속 샘플·이벤트 전체가 필요 없고 최소 지연으로 최신 시선 위치만 필요하면 `NewFloatSampleAvailable`/`NewestFloatSample` 쌍(`EyeLink_GCFastSamples` 참고)을 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/EyeLink_BufferedEndSacEvents](https://psychtoolbox.org/docs/EyeLink_BufferedEndSacEvents) · 확인: 2026-12-24 · 관련: [EyeLink_BufferedFixUpdateEvents](EyeLink_BufferedFixUpdateEvents.md), [EyeLink_FixWindowBufferedSamples](EyeLink_FixWindowBufferedSamples.md), [EyeLink_GCFastSamples](EyeLink_GCFastSamples.md), [Eyelink('GetNextDataType')](Eyelink-GetNextDataType.md), [Eyelink('GetFloatData')](Eyelink-GetFloatData.md)</sub>
