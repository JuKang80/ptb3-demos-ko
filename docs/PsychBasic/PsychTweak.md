# PsychTweak

- **원문 URL**: https://psychtoolbox.org/docs/PsychTweak
- **확인 날짜**: 2026-12-25
- **번역 범위**: 공식 `PsychTweak` 문서 전체 요약·재구성 (MEX 로드 전 호출 원칙, 공통·GStreamer·LibUSB·Linux 전용·MS-Windows 전용 하위 명령과 기본값, 시계 우회 옵션 및 원문 변경 이력). 단, `'Reset'` 초기화 대상 범위, `'PrepareForVirtualMachine'` 내부 변경 항목, `'UseGPUIndex'` 오류 처리 및 Windows 지원 여부, `'GStreamerDebug'` 기본값, `'DontDisableProcessorIdling'`의 명시적 기본 숫자값은 원문 미기재(`미확인`).

## 개요

`PsychTweak`은 Psychtoolbox의 다양한 저수준 동작 파라미터를 조정(tweak)하는 함수입니다. (공식 경로: `Psychtoolbox/PsychBasic/PsychTweak.m`)

- 이러한 조정은 특정 파일 하나가 아니라 **모든 MEX 파일**에 영향을 미치는 경우가 많습니다.
- **호출 순서 필수 주의**: 다른 Psychtoolbox MEX 파일을 사용하기 **전에** 반드시 실행해야 합니다. 그렇지 않으면 MEX 파일들이 일관된 설정을 읽지 못해 이상한 동작이 발생할 수 있습니다. 확신이 없으면 실행 전에 **`clear mex`** 를 먼저 호출하세요.
- **[역주]** 원문에 목적어가 생략된 `"allows to tweak"` / `"allows to override"` / `"allows to skip disable of processor idling"` / `"allows to workaround"` 구문이 반복 등장합니다(`allows you to ...`, `disabling`, 동사형 `work around`가 문법적으로 자연스럽습니다). 또한 주요 섹션 헤더(`Available subfunctions:`, `Debugging of ...`, `Linux only tweaks`, `MS-Windows only tweaks`)가 문서 제목(`<h2>`)보다 상위인 `<h1>` 태그로 렌더링되어 있습니다.

## 공통 하위 명령

| 호출 구문 | 기본값 | 설명 |
|---|---|---|
| `PsychTweak('Reset')` | — | 전부는 아니지만 일부 조정값을 기본값으로 초기화 |
| `PsychTweak('PrepareForVirtualMachine')` | — | 가상 머신(VM) 환경에서 Psychtoolbox가 어느 정도 동작하도록 설정 조정. 실사용(production)에는 부적합하지만 기초 테스트·개발이나 간단한 데모 실행 용도 |
| `PsychTweak('ScreenVerbosity', verbosity)` | `3` | `Screen()`의 초기 로그 출력 상세도 설정(`Screen('Preference', 'Verbosity')`로 재정의 가능). `3` = Errors + Warnings + 일부 Info 출력 |
| `PsychTweak('UseGPUIndex', gpuidx)` | `0` (전통적 멀티 GPU 기준) | Linux 및 macOS(원문 `OSX`) 멀티 GPU 시스템에서 자동 선택 대신 인덱스 `gpuidx`의 GPU를 저수준 접근에 사용 |

- **멀티 GPU 참고 (`UseGPUIndex`)**: 하이브리드 그래픽 MacBookPro 노트북은 자동 처리되므로 수동 선택이 필요 없습니다. MacPro나 고성능 GPU가 여러 개 장착된 PC 워크스테이션에서는 기본적으로 첫 번째 GPU(인덱스 **`0`**)가 항상 선택되는데, 이 명령으로 이를 재정의할 수 있습니다.
- **[역주]** 원문 `UseGPUIndex` 설명에 구 OS 명칭 `"OSX"`와 붙여쓴 `"MacBookPro"`, `"MacPros"` 표기가 사용되었으며, 웹페이지에서 `MacBookPro`·`MacPros`·`GPUs`에 무관한 자동 링크가 걸려 있습니다.

## GStreamer 및 USB 디버깅

### GStreamer 기반 함수 디버깅

- `PsychTweak('GStreamerDebug', debugconfig);`
  - GStreamer 저수준 디버그 출력 상세도를 선택합니다. 옵션 설명은 GStreamer 디버깅 도구 문서(`https://gstreamer.freedesktop.org/documentation/tutorials/basic/debugging-tools.html`)를 참고하세요.
- `PsychTweak('GStreamerDumpFilterGraph', targetDirectory);`
  - 주요 파이프라인 상태가 바뀔 때마다 현재 미디어 처리 파이프라인 스냅샷을 `.dot` 파일로 덤프하도록 GStreamer에 요청합니다. 이 `.dot` 파일은 GraphViz 같은 오픈소스 도구로 파이프라인 전체 구조와 상태를 시각화할 수 있습니다. `targetDirectory`는 `.dot` 파일을 쓸 **기존 디렉터리의 전체 경로**여야 합니다.
- `PsychTweak('GStreamerPlaybackThreadingMethod', methodId);`
  - 사용자 코드가 멀티스레드 비디오 디코딩을 요청할 때 GStreamer가 사용할 디코딩 방식을 지정합니다(일부 코덱만 지원).
    - `1` = Frame-Threading
    - `2` = Slice-Threading
    - `3` (`2+1`) = Frame + Slice threading (**기본값**)
- **[역주]** 원문에 `[GStreamer](GStreamer)`가 4회 깨진 마크다운 링크로 노출되어 있고, `GStreamerDebug` 안내 URL 끝에 불필요한 백슬래시(`\`)가 붙어 링크 일부로 포함되었습니다(`...debugging-tools.html\`).

### USB 기반 함수 디버깅

- `PsychTweak('LibUSBDebug', verbosity);`
  - 현재 `libusb-1.0` 기반 함수(`PsychHID`, `PsychKinectCore`, 일부 비디오 캡처 함수 등)의 저수준 디버그 출력 상세도를 설정합니다.
    - `0` = Silence (**기본값**)
    - `1` = Errors
    - `2` = Errors + Warnings
    - `3` = Errors + Warnings + Info messages
- **[역주]** 원문 `"e.g,"`에서 두 번째 마침표가 누락되었습니다(`e.g.,`).

## Linux 전용 조정

### `PsychTweak('GetSecsClock', clockid);`

`GetSecs`, `WaitSecs`, 그리고 `Screen()`·`PsychPortAudio()` 등의 모든 타이밍 및 타임스탬프에 사용할 시스템 시계 유형을 선택합니다.

| `clockid` | 시계 상수 | 특성 및 기본값 여부 |
|---|---|---|
| `0` | `CLOCK_REALTIME` (`gettimeofday()` / wall clock) | **기본값**. 1970년 1월 1일 자정 이후 초 카운트. 관리자·NTP·윤초로 시간이 앞뒤로 점프할 수 있으나, NTP/PTP로 여러 컴퓨터 간 시계를 동기화하기 쉬움 |
| `1` | `CLOCK_MONOTONIC` | 뒤로 점프하지 않고 항상 단조 증가(0점은 보통 부팅 시각). 절전/일시 중단 중 멈추며 NTP/PTP로 천천히 보정(slew)됨. 장비 간 공통 시각이 불필요할 때 효율적 |
| `4` | `CLOCK_MONOTONIC_RAW` | `CLOCK_MONOTONIC`과 같으나 NTP/PTP 외부 기준 시각에 의한 보정 미수행 |
| `7` | `CLOCK_BOOTTIME` | `CLOCK_MONOTONIC`과 같으나 시스템 절전 중에도 계속 카운트 |

- **검증 범위 주의**: 정밀도와 정확성이 어느 정도 검증된 값은 **`0`과 `1`뿐**입니다. 그 외 설정은 함수 오동작이나 정밀도 저하를 유발할 수 있습니다.
- **[역주]** 원문에 `"a NTP"`(`an NTP`), `"can not"`(`cannot` 권장), `"may cause to functions to malfunction"`(`to` 중복: `may cause functions to malfunction`) 오류가 있습니다.

## MS-Windows 전용 조정

### `PsychTweak('DontDisableProcessorIdling', dontDisable);`

- `dontDisable`을 `1`로 설정하면 `OpenWindow`의 비디오 리프레시 보정 및 시작 타이밍 테스트 등 특정 `Screen()` 연산 중 프로세서 유휴(idling) 비활성화를 수행하지 않습니다.
- 기본적으로는 일부 테스트 동안 프로세서 유휴를 비활성화해 CPU 코어를 `100%` 바쁘게 유지하고 C1 이상의 높은 C-state 진입을 막습니다. 유휴 전력 소비는 일시적으로 늘어나지만 C-state 전환으로 인한 타이밍 잡음을 줄여 오탐(false positive) 테스트 실패를 줄이는 목적입니다. 단, 서드파티 CPU 성능 튜닝 도구와 간섭할 수 있어 비활성화 우회 옵션이 제공됩니다.

### `PsychTweak('BackwardTimejumpTolerance', secs);` / `PsychTweak('ForwardTimejumpTolerance', secs);`

- 하드웨어 결함 등으로 MS-Windows 시스템 시계가 오류 처리 없이 과거(`Backward`) 또는 미래(`Forward`)로 점프하는 것을 최대 `secs`초까지 허용합니다.
- **기본 허용치**:
  - `BackwardTimejumpTolerance`: **`100` 나노초 (`1e-7`초)** — 일부 Intel Core i5 / i7 CPU에서는 수 마이크로초에서 **`10`마이크로초** 이상 오차가 보고된 바 있음.
  - `ForwardTimejumpTolerance`: **`250` 밀리초 (`0.25`초)** — 정상 시스템에서 큰 오차를 기대해서가 아니라 고부하 시스템의 오탐 경고를 피하기 위한 여유치.

### `PsychTweak('ExecuteOnCPUCores', corelist);`

- 멀티코어/멀티프로세서 환경에서 타이밍에 민감한 PTB 처리 스레드의 실행을 특정 논리 코어 부분집합으로 제한합니다.
- `corelist`는 허용할 코어 번호 벡터이며 **`0`부터 시작**합니다(첫 번째 코어 = `0`).
- **기본 동작**: Windows Vista 이상 및 Windows 외 OS에서는 제한하지 않으며, **Windows XP**에서는 모든 스레드를 코어 `0`으로 제한합니다. (단, 어느 OS에서든 타이밍 버그가 감지되면 PTB가 보통 자동으로 단일 코어 모드로 전환해 자체 해결을 시도합니다.)
- 작업 부하가 높은 환경에서는 성능과 전반적 타이밍 동작을 심각하게 저하시킬 수 있으므로 시스템 구성에 따라 득실을 판단해야 합니다.

### `PsychTweak('ClockWorkarounds' [, warning = 1][, lockCores = 1][, lowres = 0][, abort = 0][, defaultlowres = 0]);`

하드웨어 결함·설정 오류로 시계 문제가 감지될 때 PTB의 대응 방식을 불리언 플래그(`1` = 활성, `0` = 비활성)로 제어합니다.

| 플래그 | 기본값 | 설명 |
|---|---|---|
| `warning` | `1` | 잠재적 타이밍 손상 위험에 대한 중요 경고를 명령 창에 출력 |
| `lockCores` | `1` | 이상 징후 최초 감지 시 모든 처리 스레드를 CPU 코어 `0`에 고정해 단일 프로세서 모드로 전환 후 계속 실행(다른 코어가 놀아 성능·타이밍 저하 가능) |
| `lowres` | `0` | `lockCores`가 꺼져 있거나 효과가 없을 때 **`+/- 1` msec** 해상도의 저해상도 백업 타이머로 전환. `PsychPortAudio`·비디오 캡처/녹화·하드웨어 I/O 실패 및 새 타이밍 문제를 유발할 수 있어 기본 비활성 |
| `abort` | `0` | `lockCores` 우회 적용 후에도 시계 오류가 재발하면 사용자 스크립트/세션을 중단 |
| `defaultlowres` | `0` | 고정밀 시계를 무시하고 기본으로 저해상도 백업 타이머 사용(`lowres`와 동일한 문제로 실사용 비권장) |

- **[역주]** 원문 MS-Windows 섹션에 다음 오타·표기 오류가 있습니다: (1) 약어 `"ie."` / `"ie.,"`가 반복 사용되었습니다(`i.e.,`가 맞음). (2) `"cpu's"`는 복수형 아포스트로피 오기(`CPUs`), `"fuzzyness"`는 `fuzziness`의 오타, `"WindowsXP"`는 띄어쓰기 누락입니다. (3) `ClockWorkarounds` 설명에 `"warn user about ... in its scripts"`(관사 `the` 누락 및 대명사 `its` 오용)와 깨진 마크다운 링크 `[ExecuteOnCPUCores](ExecuteOnCPUCores)`가 포함되어 있습니다.

## 원문 기재 변경 이력 요약

- **2012-07-09 (`mk`)**: 최초 작성 (`9.07.2012`).
- **2014-08-31 (`mk`)**: `'DisableCVDisplayLink'` 옵션 제거 — `CVDisplayLink`는 매우 불안정하고 충돌이 잦아 PTB `3.0.12`부터 기본 비활성화되었으며, 활성화하려면 `Screen('Preference')`에서 `VBLTimestampingmode > 0`(즉, **수직 귀선(vertical retrace)** 타임스탬프 모드)을 선택해야 함.
- **[역주]** 원문 History의 `"VBLTimestampingmode"`는 일반적으로 쓰이는 설정명 대소문자 표기(`VBLTimestampingMode`)와 소문자 `m`이 다릅니다.

## 원문 미확인 사항

- `PsychTweak('Reset')`으로 초기화되는 옵션과 유지되는 옵션의 구체적 목록: `미확인`
- `PsychTweak('PrepareForVirtualMachine')`이 내부적으로 변경하는 세부 설정 목록: `미확인`
- `PsychTweak('UseGPUIndex', gpuidx)`에서 유효 범위 밖 인덱스를 지정했을 때의 동작 및 Windows 환경 지원 여부: `미확인`
- `PsychTweak('GStreamerDebug', debugconfig)`의 기본값 및 `debugconfig` 입력 형식 세부 예시: `미확인`
- `PsychTweak('DontDisableProcessorIdling', dontDisable)`의 명시적 기본 숫자값(`0` 여부, 본문에는 기본적으로 유휴 비활성화가 켜져 있다는 설명만 기재): `미확인`

## 관련 함수

- 원문 하단에 별도 `See also` 섹션은 기재되어 있지 않습니다(`미확인`). (본문에서 `Screen('Preference')`, `GetSecs`, `WaitSecs`, `PsychPortAudio`, `PsychHID`, `PsychKinectCore` 언급)
