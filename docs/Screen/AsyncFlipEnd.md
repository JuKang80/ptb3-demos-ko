# Screen('AsyncFlipEnd')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-AsyncFlipEnd
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('AsyncFlipEnd')` 문서 전체 요약·재구성 (예약된 비동기 `Flip` 완료 대기 및 결과 반환, 사전 `AsyncFlipBegin` 미호출 시 동작, 비차단 대안 `AsyncFlipCheckEnd` 안내). 단, 반환값 5개의 세부 정의, 최초 `Flip` 전 호출 시 반환값, 대기 타임아웃 지원 여부는 원문 미기재(`미확인`).

## 개요

`Screen('AsyncFlipEnd')`는 앞서 `Screen('AsyncFlipBegin')`으로 예약한 비동기 `Flip` 작업이 완료될 때까지 기다린 뒤, 해당 `Flip`의 타임스탬프와 진단 정보를 반환합니다.

```matlab
[VBLTimestamp StimulusOnsetTime FlipTimestamp Missed Beampos] = ...
    Screen('AsyncFlipEnd', windowPtr);
```

## 인자 및 반환값

| 항목 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 비동기 `Flip` 완료를 기다릴 대상 **온스크린 창** 핸들 |
| `VBLTimestamp`, `StimulusOnsetTime`, `FlipTimestamp`, `Missed`, `Beampos` | — | **자극 시작 시점** 타임스탬프 및 기타 진단 정보(개별 항목 설명은 `Screen Flip?` 도움말 참조) |

## 동작 규칙

- **예약된 비동기 `Flip`이 진행 중인 경우**: 지정한 **온스크린 창** `windowPtr`에서 비동기 `Flip`이 끝날 때까지 실행을 멈추고(blocking) 기다린 뒤, 원문 그대로 모든 **자극 시작 시점** 타임스탬프와 기타 진단 정보(`"ie. all the stimulus onset timestamps and other diagnostic information"`)를 반환합니다.
  - **[역주]** 원문에 `"ie."`(`i.e.,`의 두 번째 마침표 누락)가 쓰였습니다.
- **이전에 `AsyncFlipBegin`을 호출하지 않은 경우**: 원문 그대로 직전 `Flip`이 동기 `Screen('Flip')`이었든 오래전에 끝난 비동기 `Flip`이었든 상관없이(`"regardless if it was a synchronous Screen('Flip') or an asynchronous flip long finished ago"`) 기다리지 않고 즉시 마지막으로 완료된 `Flip`의 결과를 반환합니다.
  - **[역주]** 원문에 `"regardless if"`(`regardless of whether`가 문법적으로 자연스러움)와 `"long finished ago"`(`finished long ago`의 어순 오류)가 있습니다.
- **비차단(non-blocking) 대안**: 작업이 아직 끝나지 않았을 때 스크립트 실행을 멈추지 않고 폴링(polling) 방식으로 상태만 확인하려면 `Screen('AsyncFlipCheckEnd')`를 사용합니다.

## 원문 미확인 사항

- 반환값 5개(`VBLTimestamp`, `StimulusOnsetTime`, `FlipTimestamp`, `Missed`, `Beampos`)의 개별 의미·단위(원문은 `Screen Flip?` 참조만 안내): `미확인`
- **온스크린 창**을 연 뒤 단 한 번도 `Flip`을 수행하지 않은 상태에서 `AsyncFlipEnd`를 호출했을 때의 반환값: `미확인`
- 완료 대기 시 최대 대기 시간(timeout) 설정 가능 여부: `미확인`

## 관련 함수

- `DrawingFinished`
- `WaitUntilAsyncFlipCertain`
- `AsyncFlipBegin`
- `AsyncFlipCheckEnd`
- `AsyncFlipEnd` *(원문 `See also`에 자기 자신이 포함됨)*
- `Flip`
