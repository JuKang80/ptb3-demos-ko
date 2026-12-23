# Screen('WaitUntilAsyncFlipCertain')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-WaitUntilAsyncFlipCertain
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('WaitUntilAsyncFlipCertain')` 문서 전체 요약·재구성 (비동기 `Flip`의 다음 수직 귀선(vertical retrace) 실행 확정 대기, OS·GPU·전체 화면 제약, 저지연 트리거·오디오 사전 시작 활용 목적, 3개 반환 타임스탬프 의미). 단, 미지원 환경·창 모드·사전 `AsyncFlipBegin` 미호출 시 오류 처리, 선행 감지 시간의 구체적 수치, 타임아웃 설정 여부는 원문 미기재(`미확인`).

## 개요

`Screen('WaitUntilAsyncFlipCertain')`은 지정한 **온스크린 창**(`windowPtr`)에서 앞서 `Screen('AsyncFlipBegin', ...)`으로 예약한 비동기 `Flip`이 **다음 수직 귀선(vertical retrace)** 시점에 반드시 실행될 것이 확정되거나 이미 실행 완료될 때까지 대기한 뒤, `Flip` 예정·완료 시각과 확정 감지 시각을 반환합니다.

```matlab
[VBLTimestamp StimulusOnsetTime swapCertainTime] = ...
    Screen('WaitUntilAsyncFlipCertain', windowPtr);
```

## 인자 및 반환값

| 항목 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 진행 중인 비동기 `Flip`의 확정 여부를 대기할 **온스크린 창** 핸들 |
| `VBLTimestamp` | — | 실제 `Flip`이 일어날 예정이거나 이미 일어난 시스템 시각(초 단위)의 고정밀 추정치 |
| `StimulusOnsetTime` | — | **자극 시작 시점** 추정치 |
| `swapCertainTime` | — | **버퍼 스왑** 확정이 감지된 시스템 시각 |

## 동작 원리 및 활용 목적

- **그래픽 카드 상태 확인**: 원문은 이 방식이 그래픽 카드의 "마음을 읽어(`read the mind`)" 다음 **수직 귀선(vertical retrace)**에서 디스플레이 **버퍼 스왑**이 일어날지, 즉 원문 그대로 그래픽 카드 과부하·기타 과부하 조건이나 시스템 타이밍 지터·지연 때문에 스왑이 미뤄질 가능성이 없는지(`"ie., not possibly delayed by graphics card overload, other overload conditions or system timing jitter/delays"`)를 판별한다고 설명합니다.
  - **[역주]** 원문에 `"ie.,"`(`i.e.,`의 두 번째 마침표 누락)가 쓰였습니다.
- **선행 시작(head start) 확보**: 이상적인 경우 실제 **자극 시작 시점**보다 수 밀리초 앞서 **자극 시작 시점**을 알 수 있습니다. 이를 통해 사운드 출력이나 동작까지 수 밀리초가 걸리는 느린 트리거 신호 출력처럼 약간의 시작 지연(startup latency)이 있어 사전 준비(원문 `"headstart"`)가 필요한 작업을 **자극 시작 시점**에 정밀하고 신뢰성 있게 동기화할 수 있습니다.
  - **[역주]** 원문에 `"headstart"`로 붙여 썼으나 표준 영어 표기는 `"head start"`(띄어쓰기)입니다.
- **반환값 표기 참고**: 원문 그대로 실제 `Flip`이 일어날 예정이거나 이미 일어난 시각(`"when the actual flip will- or has happened"`)을 초 단위 고정밀 추정치로 `VBLTimestamp`에, **자극 시작 시점** 추정치(`"Stimulus-onset time"`)를 `StimulusOnsetTime`에, **버퍼 스왑** 확정 감지 시각(`"certainty of bufferswap"`)을 `swapCertainTime`에 반환합니다.
  - **[역주]** 원문에 (1) `"will- or has happened"`(표준 표현은 `"will happen or has happened"`), (2) 앞 문단의 `"stimulus onset"`과 다른 `"Stimulus-onset time"` 대소문자·하이픈 혼용, (3) `"bufferswap"` 붙여쓰기(표준은 `buffer swap`)가 혼재해 있습니다.

## 지원 환경 및 실험적 기능 주의사항

- **지원 OS 및 GPU**: Linux와 `MacOS/X`에서만 동작하며, AMD/ATI의 `Radeon X1000/HD2000/...` 시리즈 이후(또는 동급 `FireGL` 카드) 하드웨어에서만 지원됩니다.
- **macOS 커널 드라이버 필수**: 원문 그대로 `MacOS/X`에서는 `PsychtoolboxKernelDriver`가 로드되어 있어야 동작합니다(`"On MacOS/X, the PsychtoolboxKernelDriver needs to be loaded for this to work (see help PsychtoolboxKernelDriver))."`).
  - **[역주]** 원문에 `"PsychtoolboxKernelDriver))"`으로 닫는 괄호 `)`가 하나 중복되어 있으며, `"MacOS/X"`는 현행 공식 명칭 `macOS`의 구 표기입니다.
- **전체 화면 전용 및 실험적 상태**: 이 기능은 전체 화면(fullscreen) 모드에서만 동작하며 **실험적(experimental)** 기능으로 분류됩니다. 사용 환경에 따라 안정적으로 동작하지 않을 수 있습니다.

## 원문 미확인 사항

- 미지원 OS(Windows 등), 미지원 GPU(NVIDIA·Intel·Apple Silicon 등), 창 모드, 또는 `PsychtoolboxKernelDriver` 미로드 상태에서 호출했을 때의 오류·반환 동작: `미확인`
- 사전에 `Screen('AsyncFlipBegin')`을 호출하지 않았거나 비동기 `Flip`이 이미 끝난 뒤 호출했을 때의 세부 동작: `미확인`
- `StimulusOnsetTime`과 `swapCertainTime`의 명시적 단위(직전 `VBLTimestamp`는 초 단위로 명시되었으나 두 반환값 문장에는 단위 표기 생략): `미확인`
- **자극 시작 시점** 대비 선행 감지 시간("수 밀리초 전")의 구체적 범위 및 대기 타임아웃 설정 가능 여부: `미확인`

## 관련 함수

- `AsyncFlipBegin`
- `AsyncFlipCheckEnd`
- `AsyncFlipEnd`
