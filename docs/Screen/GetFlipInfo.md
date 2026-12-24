# Screen('GetFlipInfo')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-GetFlipInfo
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('GetFlipInfo')` 문서 전체 요약·재구성 (Linux X11/GLX 및 Wayland 지원 조건, 완료된 **버퍼 스왑** 로깅 활성화·비활성화·큐 조회, `infoType` `0`~`5` 동작, 반환 구조체 `info`의 5개 필드 및 `SwapType`별 타임스탬프 신뢰도 기준). 단, 시그니처의 `auxArg1` 용도, 미지원 플랫폼 호출 동작, 큐가 비었거나 용량을 초과했을 때의 동작, 타임스탬프 기준 시계는 원문 미기재(`미확인`).

## 개요

`Screen('GetFlipInfo')`는 지정한 **온스크린 창**(`windowPtr`)에서 완료된 `Flip` 작업에 관한 타임스탬프와 상태 정보를 구조체(`info`) 등으로 조회하거나, 완료 로그 기록을 켜고 끄는 함수입니다.

```matlab
info = Screen('GetFlipInfo', windowPtr [, infoType=0] [, auxArg1]);
```

- **지원 환경 제한**: 현재 무료(오픈소스) 그래픽 드라이버를 사용하는 **Linux X11/GLX** 환경과 `presentation_feedback` 확장을 지원하는 **Linux/Wayland** 환경에서만 지원됩니다.
- **기본 동작 방식**: 원문 그대로 `Screen('Flip')`, `Screen('AsyncFlipBegin')` 등으로 트리거되어 완료된 모든 **버퍼 스왑**(`"all completed bufferswaps"`)에 대해 로깅을 활성화하면, `Flip`이 끝날 때마다 작은 `info` 구조체가 원문 그대로 내부 큐에 저장됩니다(`"stored in a internal queue"`). 로깅은 **기본적으로 비활성화**되어 있으며, 이 함수로 로깅을 켜거나 끄고 큐에서 구조체를 꺼내올 수 있습니다.
  - **[역주]** 원문에 다음과 같은 표기·문법 오류가 있습니다: (1) 띄어쓰기 없이 `"bufferswaps"`(`buffer swaps`)로 표기되었습니다. (2) 모음 앞 부정관사가 `"a internal queue"`로 쓰였습니다(`an internal queue`가 맞습니다). (3) 시그니처에 선택 인자 `auxArg1`이 기재되어 있으나 원문 본문에는 `auxArg1`의 역할이나 사용법에 대한 설명이 전혀 없습니다.

## 인자 및 `infoType` 동작

- **`windowPtr`**: 정보를 조회할 **온스크린 창** 핸들입니다.
- **`infoType`** (선택, 기본값 `0`): 수행할 조회·제어 모드를 숫자로 지정합니다.

| `infoType` | 동작 |
|---|---|
| `0` (또는 생략) | 가장 최근에 호출된 `Flip`의 핸들 번호를 반환합니다. 예를 들어 `53`이 반환되면 `info.SwapbuffersCount` 필드가 `53`인 `info` 구조체가 해당 `Flip`의 로그를 담고 있습니다. 원문 그대로 특정 `Flip`과 기록된 타임스탬프 및 기타 정보를 서로 연결할 수 있습니다(`"with a info.SwapbuffersCount field of 53"`, `"This allows to associate"`). |
| `1` | `Flip` 완료 정보 로깅을 활성화합니다. |
| `2` | `Flip` 완료 정보 로깅을 비활성화합니다. |
| `3` | 내부 큐에 저장된 가장 오래된 `Flip` 완료 정보를 구조체 `info`로 반환합니다. |
| `4` | Wayland에서 Vulkan 디스플레이 백엔드를 사용할 때만 타임스탬프 측정을 위해 필요한 수동 사전 준비를 수행합니다. **사용자 스크립트에서 직접 호출하면 안 됩니다.** |
| `5` | Wayland에서 Vulkan 디스플레이 백엔드를 사용할 때만 가장 최근에 완료된 프레젠트(present)의 타임스탬프를 반환하며, 알 수 없는 경우 `0`을 반환합니다. |

- **`auxArg1`** (선택): `미확인` (시그니처에만 존재하며 원문 본문 설명 누락).
- **[역주]** 원문에 다음과 같은 문법·표기 오류가 있습니다: (1) `"a info.SwapbuffersCount field"`는 `"an info.SwapbuffersCount field"`가 맞습니다. (2) `"This allows to associate"`는 목적어가 빠진 구문입니다(`allows you to associate` 또는 `allows associating`). (3) 인자 설명에서는 `"windowPtr"`, `"infoType"`에 큰따옴표를 썼으나 아래 필드 설명에서는 `'infoType'`에 작은따옴표를 사용해 표기가 혼용되었습니다.

## 반환 구조체 `info`의 필드 (`infoType = 3`)

| 필드명 | 설명 |
|---|---|
| `OnsetTime` | 완료된 `Screen('Flip')` 작업의 시각적 **자극 시작 시점**(visual stimulus onset time) |
| `OnsetVBLCount` | `Flip`이 완료된 시점의 비디오 화면 갱신 주기(**수직 귀선(vertical retrace)** / VBL) 카운트 |
| `SwapbuffersCount` | 이 `info` 구조체의 일련번호(`infoType = 0`에서 반환되는 핸들 번호에 대응) |
| `SwapType` | `Flip`이 어떤 방식으로 실행되었는지를 나타내는 GPU 선택 전략에 관한 저수준 정보 |
| `BackendFeedbackString` | 디스플레이 백엔드(예: GLX vs. Wayland)에 특화된 추가 정보를 담은 문자열 |

### `SwapType`별 타이밍 및 타임스탬프 신뢰도

- **`'Pageflip'` 포함 유형**: 현재 `SwapType` 필드에 `'Pageflip'` 문자열(또는 부분 문자열)이 포함된 `Flip`만 타이밍이 안정적이고 타임스탬프를 신뢰할 수 있는 것으로 간주됩니다. 그중 `'ImprecisePageflip'`을 제외한 다른 `'Pageflip'` 유형은 시간 영역에서 높은 품질을 제공합니다.
- **`'ImpreciseCopy'` (Wayland)**: 원문 그대로 Wayland 디스플레이 서버(`"On Wayland dislay servers"`)에서는 `SwapType`이 `'ImpreciseCopy'`인 경우에도 타이밍 자체는 양호하지만, **자극 시작 시점** 타임스탬프의 정밀도와 정확도는 다소 떨어질 가능성이 높습니다.
- **`'ImprecisePageflip'`**: 원문 그대로 **자극 시작 시점** 타임스탬프의 정밀도와 정확도가 약간 낮은 것으로 간주됩니다(`"'ImprecisePageflip' is also considered having slightly less precise and accurate onset timestamps."`).
- **[역주]** 원문에 다음과 같은 오타·문법 오류가 있습니다: (1) `"Wayland dislay servers"`는 `"display"`의 오타(`p` 누락)입니다. (2) `"is also considered having"`은 문법적으로 `"is also considered to have"`가 자연스럽습니다. (3) 원문 중간의 `The info struct contains the following fields` 소제목이 페이지 제목(`h2`)보다 상위 레벨인 `h1`으로 렌더링되어 있습니다.

## 원문 미확인 사항

- 시그니처의 선택 인자 `auxArg1`의 용도, 자료형, 기본값: `미확인`
- 미지원 플랫폼(Windows, macOS, Linux 독점 그래픽 드라이버 등)에서 호출했을 때 오류 발생 여부 또는 기본 반환값: `미확인`
- `infoType`이 `1`, `2`, `4`일 때의 반환값 `info` 내용과 `infoType = 3` 호출 시 내부 큐가 비어 있을 때의 반환값(예: 빈 행렬 `[]` 여부): `미확인`
- 내부 큐의 최대 보관 개수·오버플로 정책 및 `infoType = 2`로 로깅을 중지했을 때 기존 큐 항목 유지·초기화 여부: `미확인`
- `OnsetTime`과 `infoType = 5` 반환값의 기준 시계(예: `GetSecs` 기준 여부) 및 `SwapType`·`BackendFeedbackString`이 취할 수 있는 전체 문자열 목록: `미확인`

## 관련 함수

- `OpenWindow`, `Flip`, `NominalFrameRate`
