# Screen('GetWindowInfo')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-GetWindowInfo
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('GetWindowInfo')` 문서 전체 요약·재구성 (`infoType` `-1`~`9` 모드별 동작, GPU 렌더링 시간 측정 절차, 기본 반환 구조체의 타이밍·디스플레이·VRR·GPU 휴리스틱 전체 필드 정리). 단, `infoType` `2`·`3`·`9`의 세부 입출력 구조, `infoType=8`의 미해당 시 반환값, `infoType=7`에서 제외되는 필드 목록, `GPULastFrameRenderTime` 단위, `GLSupportsFP32Shading=0` 의미 및 `VRRStyleHint` 코드 정의는 원문 미기재(`미확인`).

## 개요

`Screen('GetWindowInfo')`는 지정한 **온스크린 창**(`windowPtr`)에 관한 다양한 내부 상태, 타이밍, 디스플레이 및 GPU 정보를 담은 구조체(`struct`) 또는 단일 상태 값을 반환합니다. 대부분의 기본 구조체 필드는 일반 사용자보다는 디스플레이 테스트 등 Psychtoolbox 내부 M-파일에서 활용하기 위해 제공됩니다.

```matlab
info = Screen('GetWindowInfo', windowPtr [, infoType=0] [, auxArg1]);
```

## 주요 인자 및 `infoType` 모드

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 정보를 조회할 **온스크린 창** 핸들 |
| `infoType` | `0` | 조회할 정보 유형 또는 동작 모드 (`-1`, `0`, `1`~`9`) |
| `auxArg1` | (선택) | `infoType = 3`일 때 저수준 윈도우 서버 설정 변경에 사용하는 보조 인자 |

| `infoType` | 동작 및 반환 내용 |
|---|---|
| `0` (**기본값**) | `windowPtr`에 대해 사용 가능한 모든 정보를 담은 구조체 반환. **단, 비동기 `Flip`이 활성 상태가 아니거나 이미징 파이프라인(imaging pipeline)이 완전히 활성화된 경우에만 호출 가능** |
| `-1` | **온스크린 창**의 OpenGL 컨텍스트만 활성화 (**전문가 전용 / Expert use only**) |
| `1` | 연결된 디스플레이 장치의 현재 래스터빔 위치(rasterbeam position)만 반환 (미지원 시 **`-1`**) |
| `2` | 윈도우 서버(window server) 관련 정보 반환 (미지원 시 **`-1`**) |
| `3` | `auxArg1`에 따라 저수준 윈도우 서버 설정 변경. 원문 경고: 정확히 이해하고 관련 PTB 소스코드를 직접 읽은 경우가 아니면 **절대 사용하지 말 것(`Do *not* use`)** |
| `4` | 비동기 `Flip`의 현재 활성 상태를 단일 값으로 반환 (`Screen('AsyncFlipBegin')` 호출 후 대응하는 `Screen('AsyncFlipEnd')` 또는 `Screen('AsyncFlipCheckEnd')`가 아직 완료되지 않았으면 **`1`**, 그 외 **`0`**). `infoType=0` 호출 제약을 피하기 위해 비동기 `Flip` 활성 여부를 확인할 때 사용 |
| `5` | GPU 렌더링 시간 측정 시작. 직후 다음 그리기 명령부터 시계가 시작되며, 기본적으로 다음 `Screen('Flip')`, `Screen('AsyncFlipBegin')`, `Screen('DrawingFinished')` 호출 시 정지 (이미징 파이프라인 후처리 포함 전체 GPU 준비 시간 측정) |
| `6` | GPU 렌더링 시간 측정 시계를 조기 정지. `infoType=5`와 `infoType=6` 사이에 실행된 그리기 명령의 GPU 시간만 측정하며 이후 그리기 명령 및 이미징 파이프라인 후처리는 제외 |
| `7` | 기본 `infoType=0`과 같은 구조체 정보를 반환하되, `windowPtr`를 그리기 대상으로 설정하지 않고 OpenGL 컨텍스트도 활성화하지 않으며 그리기 대상 설정 없이 안전하게 조회 가능한 정보만 반환 |
| `8` | Linux 환경에서 X-Screen의 주 GPU가 `modesetting-ddx`를 사용하는 경우 **`1`** 반환 |
| `9` | 특정 클라이언트와의 상호운용(interop)에 필요한 구조체 반환. 현재 Linux와 Windows에서 OpenXR API와의 OpenGL 상호운용 요구에 맞춰져 있음 |

- 원문 그대로: `infoType=4` 설명에 `"hasn't been finished with a matching Screen('AsyncFlipEnd') or Screen('AsyncFlipCheckEnd');, zero otherwise.You can call"` 및 `"ie.,"`로 적혀 있으며, `infoType=8` 설명에는 `"the X-Screens primary gpu"`로 적혀 있습니다.
  - **[역주]** (1) `";,"` 구두점 중복 및 `".You"` 마침표 뒤 공백 누락이 있습니다. (2) `"ie.,"`는 표준 표기 `"i.e.,"`의 마침표 누락입니다. (3) `"X-Screens"`는 소유격 아포스트로피가 누락된 표기(`"X-Screen's"`)입니다.

### GPU 렌더링 시간 측정 절차 (`infoType` `5`·`6`)

1. `Screen('GetWindowInfo', windowPtr, 5)`로 측정을 시작하고 그리기 명령을 실행합니다.
2. 전체 프레임(후처리 포함)을 측정하려면 그대로 `Flip` / `AsyncFlipBegin` / `DrawingFinished`를 호출하고, 특정 구간만 측정하려면 `Screen('GetWindowInfo', windowPtr, 6)`으로 시계를 먼저 멈춥니다.
3. 측정 대상 GPU 작업이 완료된 뒤 `infoType=0`으로 조회한 구조체의 `GPULastFrameRenderTime` 필드에서 경과 렌더링 시간을 확인합니다.
4. **비동기성 및 미지원 주의**: GPU 렌더링은 비동기적으로 수행되므로 시계 정지 직후 조회하면 `GPULastFrameRenderTime`이 **`0`**일 수 있으며, 이 경우 나중에 `infoType=0`을 다시 조회해야 합니다. 또한 모든 GPU·OS가 이 기능을 지원하지는 않으며, 미지원 시 info 구조체 필드와 `infoType` `5`·`6` 호출 모두 **`0`**을 반환합니다.
   - **[역주]** 원문 여러 곳에서 GPU의 복수형을 `"GPU's"`(아포스트로피 오용, 정확한 표기는 `"GPUs"`)로 표기했습니다.

## 기본 반환 구조체 필드 (`infoType` `0` / `7`)

### 1. 타이밍·수직 귀선(vertical retrace)·`Flip` 관련 필드

| 필드명 | 설명 |
|---|---|
| `Beamposition` | 비디오 스캔아웃 주기의 현재 래스터빔 위치 |
| `LastVBLTimeOfFlip` | 마지막으로 완료된 `Screen('Flip')`의 **수직 귀선(vertical retrace)** 타임스탬프 (알 수 없으면 `0`) |
| `TimeAtSwapRequest` | 저수준 **버퍼 스왑** 명령 제출 직전에 기록된 타임스탬프 (마이크로벤치마킹용) |
| `TimePostSwapRequest` | 저수준 **버퍼 스왑** 명령 제출 직후에 기록된 타임스탬프 (마이크로벤치마킹용) |
| `VBLTimePostFlip` | VBLANK 타임스탬핑에서 얻은 선택적 `Flip` 완료 타임스탬프 (마이크로벤치마킹용) |
| `OSSwapTimestamp` | OS 내장 타임스탬핑에서 얻은 선택적 `Flip` 완료 타임스탬프 (마이크로벤치마킹용) |
| `GPULastFrameRenderTime` | `infoType=5` 사용 시 GPU가 측정한 렌더링 작업 소요 시간 |
| `RawSwapTimeOfFlip` | 마지막으로 완료된 `Screen('Flip')`의 원시 타임스탬프 (고정밀 타임스탬핑 미보정) |
| `LastVBLTime` | 마지막 **수직 귀선(vertical retrace)**이 발생한 시스템 시각 (시스템이 조회를 지원하지 않으면 `LastVBLTimeOfFlip`과 동일) |
| `VBLCount` | (그래픽) 시스템 시작 이후 **수직 귀선(vertical retrace)** 간격의 누적 횟수 (미지원 시 `0`). 현재 일부 GPU를 탑재한 macOS와 Linux에서만 지원 |
| `VideoRefreshFromBeamposition` | 래스터빔 위치 측정 방식으로 추정한 비디오 화면 갱신 주기 |
| `VBLStartLine`, `VBLEndline` | **수직 귀선(vertical retrace)** 간격의 시작/종료 주사선 (`VBLEndline`은 모든 GPU에서 사용 가능·유효하지는 않음) |
| `MissedDeadlines` | 내부 스킵 감지기 기준으로 놓친 `Screen('Flip')` **자극 시작 시점** 마감(deadline) 횟수 |
| `FlipCount` | `Flip` 명령의 총 실행 횟수 (즉, 자극 갱신 횟수) |

- **[역주]** (1) `VBLCount` 원문에 `"notsupported"`(띄어쓰기 누락, `"not supported"`)가 있습니다. (2) 필드명 `VBLStartLine`과 `VBLEndline`은 `L` 대소문자가 비일관적이나 실제 구조체 필드명이므로 원문 표기를 그대로 유지합니다. (3) `FlipCount` 원문에 `"ie.,"`(표준 표기 `"i.e.,"`)가 쓰였습니다.

### 2. OpenGL·창 상태·스왑·VRR 관련 필드

| 필드명 | 설명 |
|---|---|
| `GLVendor`, `GLRenderer`, `GLVersion` | OpenGL 구현의 제조사 이름, 렌더러 이름, 버전 |
| `GLDeviceUUID` | OpenGL 구현이 지원할 경우 고유 장치 ID, 미지원 시 빈 필드 |
| `StereoMode` | `Screen('OpenWindow', ...)`에서 요청되어 현재 선택된 스테레오 모드 |
| `StereoDrawBuffer` | 스테레오 디스플레이의 현재 그리기 버퍼 (`0` = 왼쪽 눈, `1` = 오른쪽 눈, `2` = 모노 모드에서 없음/None) |
| `ImagingMode` | `Screen('OpenWindow', ...)`에서 요청되어 현재 선택된 이미징 파이프라인 모드 |
| `MultiSampling` | `Screen('OpenWindow', ...)`에서 요청되어 현재 선택된 멀티샘플 안티앨리어싱 모드 |
| `GuesstimatedMemoryUsageMB` | 창 또는 **텍스처**의 추정 메모리 사용량(MB 단위). 매우 부정확하거나 사용 불가할 수 있음 |
| `SwapGroup` | 이 창이 할당된 스왑 그룹 ID (없으면 `0`) |
| `SwapBarrier` | 이 창의 스왑 그룹이 할당된 스왑 배리어 ID (없으면 `0`) |
| `SysWindowHandle` | **온스크린 창**의 저수준 윈도잉 시스템별 창 핸들 |
| `SysWindowInteropHandle` | **온스크린 창**의 저수준 윈도잉 시스템별 창 관련 보조 핸들 |
| `ExternalMouseMultFactor` | 일부 시스템에서 입력 좌표 재매핑(예: `RemapMouse.m`)에 적용하는 배율 |
| `VRRMode` | VRR **자극 시작 시점** 스케줄링에 실제 선택된 모드 (`1` = auto는 실제 선택 값으로 매핑됨): `0` = Off, `2` = Simple, `3` = OwnScheduled |
| `VRRStyleHint` | 현재 활성 VRR 자극 타이밍 스타일의 힌트 코드 (패러다임의 타이밍 특성에 대한 가정) |
| `VRRLatencyCompensation` | 평균 VRR **버퍼 스왑**(swapbuffers) 지연 시간의 현재 추정치 (`OwnScheduled` 모드에서 VRR 스케줄링 보상용) |

- **[역주]** (1) `ImagingMode` 원문에 `"imging pipeline mode"`(`"imaging"`의 오타)가 있습니다. (2) `SwapBarrier` 원문에 `"this windows swap group"`(소유격 아포스트로피 누락, `"this window's"`)가 있습니다. (3) `VRRStyleHint` 원문에 `"ie."`(표준 표기 `"i.e."`)가 쓰였습니다.

### 3. 내장 GPU 감지 휴리스틱 기반 필드

대부분의 일반 GPU에서 동작하는 내장 감지 휴리스틱(detection heuristic)으로 산출됩니다.

| 필드명 | 설명 |
|---|---|
| `GPUCoreId` | 그래픽 카드 GPU 코어를 대략적으로 분류한 기호 문자열. 정의된 값: ATI/AMD `R100`(매우 오래된 ATI GPU), `R300`(대략 Radeon 9000 이후), `R500`(Radeon X1000 이후), `R600`(Radeon HD2000 이후); NVIDIA `NV10`(매우 오래된 NVidia GPU), `NV30`(NV30 이후), `NV40`(Geforce6000/7000 이후), `G80`(Geforce8000 이후). 빈 문자열이면 그 외 미지정 코어 |
| `DisplayCoreId` | 디스플레이 엔진/디스플레이 GPU 제조사 (`NVidia`, `AMD`, `Intel` 또는 `GPUCoreId`와 동일). 하이브리드 그래픽 노트북에서는 `GPUCoreId`와 다를 수 있음 |
| `BitsPerColorComponent` | 창/프레임버퍼의 유효 색심도 (색상 채널 성분당 비트 수, bpc) |
| `GLSupportsFBOUpToBpc` | `0` = 프레임버퍼 객체(FBO) 미지원, 그 외에는 최대 지원 bpc (`8`, `16`, `32`) |
| `GLSupportsBlendingUpToBpc` | 하드웨어 가속 프레임버퍼 블렌딩(알파 블렌딩)의 최대 지원 bpc |
| `GLSupportsTexturesUpToBpc` | **텍스처**의 최대 지원 bpc (`8`, `16`, `32`) |
| `GLSupportsFilteringUpToBpc` | **텍스처**의 하드웨어 가속 선형 필터링 최대 지원 bpc (`8`, `16`, `32`) |
| `GLSupportsPrecisionColors` | `1` = 부동소수점 색상 모드에서 PTB의 특수 지원 없이도 하드웨어가 완벽한 32 bpc 색상을 래스터화할 수 있음, `0` = 동작을 위해 PTB의 특수(더 느린) 지원 필요 |
| `GLSupportsFP32Shading` | `1` = GPU의 모든 내부 연산이 IEEE 단정밀도 32비트 부동소수점(FP32)으로 수행됨 (매우 정확) |
| `GPUMinorType` | 제조사별 숫자형 GPU ID (현재 NVidia는 칩 패밀리, AMD는 디스플레이 엔진 리비전; 알 수 없으면 **`-1`**). 예고 없이 변경될 수 있음 |

- **[역주]** `GPUMinorType` 원문에 구어체 약어 `"atm."`(`at the moment`)이 사용되었습니다.

## 원문 미확인 사항

- `infoType = 2`(윈도우 서버 정보) 반환값의 구체적 형식 및 `infoType = 3`의 `auxArg1` 세부 규격: `미확인`
- `infoType = 7` 호출 시 그리기 대상 없이 안전하지 않아 제외되는 구체적 필드 목록: `미확인`
- `infoType = 8` 호출 시 Linux가 아니거나 `modesetting-ddx`를 사용하지 않을 때의 반환값: `미확인`
- `infoType = 9` 반환 구조체의 세부 필드 목록 및 미지원 OS(예: macOS)에서의 동작: `미확인`
- `GPULastFrameRenderTime`의 명시적 시간 단위(초 vs 밀리초), `GLSupportsFP32Shading`이 `0`일 때의 의미, `VRRStyleHint`의 구체적 코드값 정의: `미확인`

## 관련 함수

- `OpenWindow`, `Flip`, `NominalFrameRate`
