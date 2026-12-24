# Screen('SetVideoCaptureParameter')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-SetVideoCaptureParameter
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('SetVideoCaptureParameter')` 문서 전체 요약·재구성 (파라미터 조회·수동/자동 제어 규칙, 일반 카메라 파라미터 18종, 장치 정보·GStreamer 파이프라인·녹화 파일 변경, 프레임 카운터, Format-7·데이터 변환·디베이어, 다중 카메라 동기화 및 트리거, FireWire 버스·PIO·온도·화이트밸런스·Basler 전용 및 실험적 마커 트래킹 플러그인). 단, 장치 의존 파라미터별 기본값·허용 범위·단위 및 액션형 명령의 반환값은 원문 미기재(`미확인`).

## 개요

`Screen('SetVideoCaptureParameter')`는 비디오 캡처 장치 `capturePtr`의 지정 파라미터 `'parameterName'` 값을 조회하거나 변경하고 이전 값 `oldvalue`를 반환합니다.

```matlab
oldvalue = Screen('SetVideoCaptureParameter', capturePtr, 'parameterName' [, value]);
```

## 기본 호출 규칙

- **`value` 지정**: `'parameterName'`을 `value`로 설정하고 해당 파라미터를 **수동 제어 모드(manual control mode)**로 전환합니다.
- **`value` 생략**: 현재 설정값을 조회해 반환합니다.
- **`'Auto'` 접두사**: `'parameterName'`이 `'Auto'`로 시작하면 지원되는 장치에서 해당 파라미터를 **자동 제어 모드(automatic control)**로 전환합니다.
- **반환값과 미지원 처리**: 어떤 경우든 이전 값(`oldvalue`)이 반환됩니다. 지원하는 파라미터 종류와 범위는 장치·운영체제마다 크게 다르며(일부만 지원하거나 전혀 지원하지 않을 수 있음), 미지원 `'parameterName'`을 지정하면 요청은 조용히 무시되고 반환값으로 원문 그대로 매우 큰 수인 `DBL_MAX`(`"DBL_MAX"` / `"- a very high number"`)가 반환됩니다.
  - **[역주]** 공식 웹 페이지에서 `"DBL_MAX"` 다음 줄의 `"- a very high number"`가 마크다운 목록 문법으로 파싱되어 문장 중간부터 불릿 리스트(`<ul><li>`)로 잘못 렌더링되어 있습니다.

## 1. 일반 카메라·캡처 제어 파라미터

장치가 지원하는 경우 다음 18개 파라미터를 사용할 수 있습니다.
- `'Brightness'`, `'Gain'`, `'Exposure'`, `'Shutter'`, `'Sharpness'`, `'Hue'`, `'Saturation'`, `'Gamma'`, `'Iris'`, `'Focus'`, `'Zoom'`, `'Pan'`, `'Tilt'`, `'OpticalFilter'`, `'CaptureSize'`, `'CaptureQuality'`, `'FrameRate'`, `'TriggerDelay'`

## 2. 장치 조회·GStreamer·녹화 파일 제어

| 파라미터명 | 동작 및 유의사항 |
|---|---|
| `'PrintParameters'` | 지원되는 모든 기능을 MATLAB/Octave 명령 창에 출력합니다. |
| `'GetVendorname'`, `'GetModelname'` | 장치 제조사 이름, 장치 모델 이름을 각각 반환합니다. |
| `'GetROI'` | 실제 캡처 관심 영역(ROI)을 반환합니다. 장치 성능에 따라 `Screen('OpenVideoCapture')`에서 요청한 ROI와 다를 수 있습니다. |
| `'SetNextCaptureBinSpec=xxx'` | 다음 `Screen('OpenVideoCapture', -9, ...)` 호출 시 비디오 소스로 사용할 `gst-launch` 문자열을 지정하거나, `deviceIndex`가 `-1`~`-8`인 `Screen('OpenVideoCapture')` 호출 시 사용할 장치 이름/경로를 지정합니다. `deviceIndex = -9`는 전달 문자열을 파싱해 GStreamer bin을 생성해 소스로 사용합니다. 아직 장치를 열지 않아 유효한 `capturePtr`가 없을 수 있으므로 특수값 `capturePtr = -1`을 사용해 호출합니다. **GStreamer 엔진 전용**입니다. |
| `'GetFramerate'` | 캡처 장치의 명목(nominal) 캡처 속도를 반환합니다. |
| `'GetBandwidthUsage'` | 현재 설정에서 카메라가 사용하는 FireWire 버스 대역폭을 `0.0`(`0%`)~`1.0`(`100%`)의 정규화된 값으로 반환합니다. 1394 버스는 사이클당 `4915` 대역폭 단위(1단위 = ISO 속도 S1600에서 쿼드렛 1개 전송 시간; S400에서는 패킷당 쿼드렛 수의 4배)를 가지며 `4915` 단위를 `100%` 사용률로 계산합니다. |
| `'SetNewMoviename=xxx'` | 비디오 녹화 대상 파일명을 `xxx`로 변경합니다. 장치를 닫고 다시 열지 않고도 파일을 바꿀 수 있으나, 캡처를 중지한 뒤 새 이름을 지정하고 다시 시작해야 합니다. |
| `'SetGStreamerProcessingPipeline=xxx'` | `libdc1394` 캡처 장치의 후처리용 `gst-launch` 스타일 GStreamer 파이프라인을 지정합니다. `recordingflags & 16`으로 멀티스레드 캡처·녹화가 활성이고 `dropframes = 0`으로 시작해 실시간 스레드가 처리하는 경우에만 지원됩니다. `Screen('GetCapturedImage')`로 반환되기 전 프레임에만 적용되며, 녹화되는 비디오 영상에는 영향을 주지 않습니다. |

- **[역주]** 원문에서 `GStreamer` 언급 5곳이 링크로 변환되지 않은 `"[GStreamer](GStreamer)"` 원문 텍스트로 노출되어 있습니다.

## 3. 프레임 카운터 및 정지 제어

- **`'StopAtFramecount'`**: 캡처를 중지할 프레임 카운터 값을 설정하거나 조회합니다.
  - 기본 동작: 자유 실행(free-running) 모드에서는 중지 전 캡처 큐를 비우고, 동기화 모드에서는 마스터 카메라와 동일한 프레임 카운터에서 정지해 모든 카메라가 같은 수의 프레임을 캡처하게 합니다.
  - **경고**: 동기화 모드에서 모든 카메라가 동시에 정지된 뒤 슬레이브 카메라가 도달할 수 없는 목표 카운트를 지정하면 정지가 불가능해져 스크립트가 완전히 멈춥니다(hard hang).
- **`'GetCorruptFramecount'`**: 수신된 손상 프레임 수를 조회합니다. 모든 카메라·OS가 감지를 지원하지 않으며 현재 `libdc1394` 엔진에만 구현되어 있습니다.
- **`'GetCurrentFramecount'`**: 현재까지 카메라에서 캡처된 프레임 수를 조회합니다.
- **`'GetFutureMaxFramecount'`**: 지금 즉시 캡처 중지를 시도했을 때 도달 가능한 현재 최대 프레임 수를 조회합니다.
- **`'GetFetchedFramecount'`**: `Screen('GetCapturedImage')`로 마지막에 가져온 프레임의 프레임 카운트(해당 프레임 캡처 시점의 `GetCurrentFramecount` 스탬프 사본)를 조회합니다.

## 4. Format-7·데이터 변환·디베이어(Debayer)

### `'PreferFormat7Modes'` (기본값 `0`)
- `0`(기본값): 비-Format-7 모드를 우선 사용하고, 요청한 ROI·프레임 속도·해상도를 만족하기 위해 필요한 경우에만 Format-7을 선택합니다.
- `1`: 다른 조건이 비-Format-7을 허용하더라도 Format-7 모드를 우선 사용합니다. 고급 카메라에서 지원하며 유연성과 버스 대역폭 절약에 유리할 수 있습니다.

### `'DataConversionMode'` (기본값 `0`)
원문 그대로 FireWire/USB 버스(`"Firewire/USB busses"`) 대역폭과 호스트 CPU/GPU 처리 부하 사이의 트레이드오프를 제어합니다(`"allowing to prioritize one over the other"`).

| 값 | 동작 및 특징 |
|---|---|
| `0` (기본값) | 상관없음(연결된 카메라에 편한 방식 선택) |
| `1` | 원시(raw) 데이터 요청 후 무가공 반환. 대역폭·메모리·CPU 부하를 최소화하지만 사용자가 직접 후처리해야 하며, 1레이어 데이터 요청 시에만 의미 있음 |
| `2` | 원시 데이터 요청 후 표준 형식(1레이어 Luminance, 3레이어 RGB)으로 후처리. 대역폭은 최소화하나 메모리 절감 효과는 없고 CPU 부하가 크게 증가 |
| `3` | 카메라에서 필터링된 모노/RGB 데이터 요청 후 무가공 반환. CPU 부하 최소화·대역폭 최대화. 1레이어 형식과 조합하면 원시 데이터를 모노로 잘못 표기하는 결함 카메라에서 원시 데이터를 얻을 수 있음 |
| `4` | 모노 데이터 요청 후 원시 데이터처럼 후처리(모노/RGB 변환). 규격 위반으로 원시 데이터를 모노 형식으로 출력하는 결함 카메라용(옵션 `2`와 유사) |

- **[역주]** 원문에 드문 복수형 `"busses"`(일반 표기는 `buses`)와 목적어 없는 `"allowing to prioritize"` 구문이 사용되었습니다.

### `'DebayerMethod'` (기본값 `0`) 및 `'OverrideBayerPattern'`
- **`'DebayerMethod'`**: 원시 센서 데이터를 RGB로 변환하는 베이어 필터링 방식을 선택합니다. 기본값 `0`이 가장 빠르고 품질이 낮으며, 숫자가 클수록 고품질·고CPU 부하입니다. 현재 시스템에 따라 `0`~`7`이 유효할 수 있습니다.
- **`'OverrideBayerPattern'`**: 원문 그대로 카메라 센서(`"your cameras sensor"`)의 베이어 필터 배열이 자동 감지되지 않아 변환이 중단될 때 수동 지정합니다: `0 = RGGB`, `1 = GBRG`, `2 = GRBG`, `3 = BGGR`.
- 두 설정 모두 `capturePtr = -1`로 호출하면 동영상 재생(movie playback) 시 사용할 방식을 설정할 수 있습니다.
- **[역주]** 원문에 소유격 아포스트로피가 빠진 `"your cameras sensor"`(`camera's`)가 있습니다.

## 5. 다중 카메라 동기화 (`'SyncMode'`) 및 하드웨어 트리거

> **지원 범위**: 현재 전용 `libdc1394` 캡처 엔진(엔진 ID `1`)에서만 지원되며, 원문 기준(2013년 11월) Linux 환경의 FireWire 카메라에서만 동작합니다.

### `'SyncMode'` (기본값 `0`)
- `0`(기본값): 자유 실행(다른 카메라와 독립 동작).
- 원문 그대로 0이 아닌 값으로 다중 카메라 동기화를 구성합니다(`"allow to synchronize"`).
  - **역할 지정**: 마스터 카메라 `1`(최대 1대; 외부 트리거 신호 소스를 쓰는 하드웨어 동기화에서는 마스터 카메라 불필요), 슬레이브 카메라 `2`.
  - **동기화 전략** (역할 `1` 또는 `2`에 아래 값 중 **정확히 하나**를 더함, 예: `1+4`):
    - `4` (**Soft-Sync**): 원문 그대로 순수 소프트웨어 동기화(`"Synchronisation happens purely in software"`). 항상 동작하지만 정확도가 낮음.
    - `8` (**Bus-Sync**): 공용 허브나 데이지 체인으로 같은 FireWire 버스에 연결된 카메라들을 약 `125 usecs` 이내로 동기화. 추가 케이블·장비가 불필요하지만 Bus-Sync 지원 카메라(보통 동일 모델·동일 설정)여야 함.
    - `16` (**Hw-Sync**): 전용 트리거 신호 분배 케이블로 마스터 카메라 또는 외부 트리거 소스에 연결. 가장 신뢰성·정확도가 높으나 추가 케이블·하드웨어가 필요하며, 원문 그대로 아래 트리거 설정 명령(`"trigger configuration commmands"`)으로 각 카메라를 개별 구성해야 함.
  - **추가 플래그 `32` (No lock-step)**: 시작·캡처·녹화는 동기화하되 정지 시점의 정확한 동시성이 불필요할 때 가산. 정지 오차를 허용하는 대신 실시간 응용의 지연을 줄일 수 있음.
- **필수 시작·정지 순서**:
  - **시작**: 참여하는 모든 슬레이브 카메라를 먼저 시작한 뒤 마지막에 마스터 카메라를 시작(이 시점에 전체 그룹의 실제 캡처 시작).
  - **정지**: 마스터 카메라를 먼저 정지(전체 그룹 정지)한 뒤 모든 슬레이브 카메라를 정지해 해제.
- **[역주]** 원문에 오타 `"commmands"`(`commands`의 오타, `m`이 3개), 미국식/영국식 철자 혼용(`synchronization` vs `"Synchronisation"`), 목적어 없는 `"allow to synchronize"`가 있습니다.

### 하드웨어 동기화(`16`)용 트리거 파라미터
- **`'TriggerMode'`**: `0` = 트리거 신호 하강 에지(falling edge)에서 노출 시작·노출 길이는 셔터 설정 제어, `1` = 하강 에지 시작·상승 에지(rising edge) 종료, `2`·`3`·`4`·`5` = 다중 노출 모드, `6`·`7` = 제조사 고유 모드.
- **`'TriggerPolarity'`**: `0` = Active low / 하강 에지, `1` = Active high / 상승 에지(반전 극성).
- **`'TriggerSource'`**: 입력 포트 선택(`0`~`3`, 포트 0~3에 대응).
- **`'GetTriggerSources'`**: 해당 카메라가 지원하는 트리거 소스 포트 목록 반환.

## 6. 하드웨어 I/O·FireWire 버스·영상 보정·Basler·플러그인

| 파라미터명 | 동작 및 유의사항 |
|---|---|
| `'PIO'` | 카메라의 범용 프로그래밍 가능 I/O 핀(최대 32핀) 조회/설정. 32비트 정수값을 원문 그대로 `double`로 주고받음(`"ie. a uint32 cast from/to a double"`). |
| `'1394BModeActive'` | FireWire-800(1394B) 모드 활성 여부 조회/설정(`1` = 활성, `0` = 기본 클래식 모드). |
| `'ISOSpeed'` | FireWire ISO 버스 속도 조회/설정. 유효값 `100`, `200`, `400`, `800`, `1600`, `3200` MBit/s(기본값 `400` MBit/s). `400` 초과는 `1394BModeActive = 1`과 1394B·고속 지원 카메라 및 컨트롤러 필요. |
| `'GetCycleTimer'` | `[firewireSeconds, GetSecsSeconds, busSeconds, busIsoCycles, busTicks]` 반환. 1번째는 디코딩된 32비트 FireWire 버스 사이클 카운트, 2번째는 조회 시점의 `GetSecs()` 시각. 원문 그대로 `busIsoCycles` 1단위는 `125 usecs`(`"A busIsoCycles takes 125 usecs"`), `busTicks`는 `1/24.576 Mhz` 추가 분해능. 버스 시간은 `128`초마다 `0`으로 순환(wrap). |
| `'ResetBus'` / `'ResetCamera'` | 연결된 FireWire/USB 버스 리셋 / 카메라 리셋. |
| `'Temperature'` | 1번째 반환값으로 목표 온도 조회/설정, 2번째 반환값으로 현재 온도 반환. |
| `'WhiteBalance'` | 화이트 밸런스 조회/설정. 1번째 인자 = U(YUV) 또는 Blue(RGB), 2번째 인자 = V(YUV) 또는 Red(RGB). 예: `[u, v] = Screen('...', camera, 'WhiteBalance' [, newU, newV]);` |
| `'WhiteShading'` | 화이트 셰이딩 보정 지점 조회/설정(입출력 1·2·3 = Red·Green·Blue). 예: `[r,g,b] = Screen('...', camera, 'WhiteShading' [, newR, newG, newB]);` |
| `'BaslerChecksumEnable'` | Basler 카메라에서 손상 프레임 감지를 위한 추가 CRC 체크섬 활성화. 원문 그대로 연산 부하가 큼(`"Compute intense!"`). |
| `'BaslerFrameTimestampEnable'` | 원문 그대로 Basler 카메라 내장 노출 시작 타임스탬프(`"Basler cameras builtin timestamping"`)로 고정밀 캡처 타임스탬프 계산(기본값은 호스트 수신 시각 기준). 많은 Basler 카메라에서는 동작하지 않음. |
| `'BaslerFrameCounterEnable'` | 소프트웨어 카운터 대신 Basler 카메라 내장 프레임 카운터 사용. 소프트웨어 제어 전원 재시작(power-cycling)을 지원하지 않는 Basler 카메라에서 사용 시 **Psychtoolbox가 완전히 멈춤(hard hang)**. |
| `'LoadMarkerTrackingPlugin='` | 캡처 중 로드할 특수 마커 트래킹 플러그인 공유 라이브러리 경로·파일명 지정(**실험적**, 예고 없이 변경 가능). |
| `'SendCommandToMarkerTrackingPlugin='` | 로드된 마커 트래킹 플러그인에 ASCII 명령 문자열 전송(**실험적**). |

- **[역주]** 원문에 다음 표기 오류가 있습니다: `"ie."`(`i.e.`), 복수 명사 앞 부정관사 `"A busIsoCycles"`(`A busIsoCycle`), 주파수 단위 대소문자 `"Mhz"`(`MHz`), `"Compute intense!"`(`Compute-intensive!`), 소유격·하이픈 누락 `"Basler cameras builtin"`(`Basler camera's built-in`).

## 원문 미확인 사항

- 일반 카메라 제어 파라미터 18종(`Brightness`~`TriggerDelay`)과 `TriggerMode`·`TriggerPolarity`·`TriggerSource`·`Temperature`·`WhiteBalance`·`WhiteShading`·`Basler*Enable`의 구체적 기본값·유효 수치 범위·단위(장치·OS 의존적, 원문 미기재): `미확인`
- 미지원 파라미터 반환값 `DBL_MAX`의 정확한 부동소수점 수치(C 표준 `double` 최댓값이나 원문 미기재): `미확인`
- `PrintParameters`, `ResetBus`, `ResetCamera`, `SetNewMoviename=xxx`, `SetNextCaptureBinSpec=xxx` 등 명령형/설정형 파라미터 호출 시 반환되는 `oldvalue`의 구체적 값: `미확인`
- `GetCycleTimer`의 각 출력 인자(`busSeconds`, `busIsoCycles`, `busTicks`)의 정확한 비트 폭 및 자료형: `미확인`

## 관련 함수

- `OpenVideoCapture`, `CloseVideoCapture`, `StartVideoCapture`, `StopVideoCapture`, `GetCapturedImage`
