# Screen('OpenVideoCapture')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-OpenVideoCapture
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('OpenVideoCapture')` 문서 전체 요약·재구성 (`deviceIndex`·숨겨진 장치·`-9` GStreamer 파이프라인, `roirectangle` 해상도/크롭 동작, `pixeldepth` 1~6, `numbuffers`, `allowfallback`, `targetmoviename`, `recordingflags` `0`~`8192`, `captureEngineType` `1`·`3`, `bitdepth` 및 대역폭/메모리 주의사항). 단, `-9` 외 음수 `deviceIndex` 규칙, `allowfallback=0` 실패 동작, `numbuffers` 하드웨어별 기본값 등은 원문 미기재(`미확인`).

## 개요

`Screen('OpenVideoCapture')`는 비디오 소스 `deviceIndex`를 **온스크린 창** `windowPtr`으로 비디오 캡처할 수 있도록 열고, 성공 시 핸들 `videoPtr`을 반환합니다.

```matlab
videoPtr = Screen('OpenVideoCapture', windowPtr [, deviceIndex][, roirectangle][, pixeldepth][, numbuffers][, allowfallback][, targetmoviename][, recordingflags][, captureEngineType][, bitdepth=8]);
```

- 원문 그대로: 시그니처에서 선택 인자 대괄호가 공백 없이 이어지고(`][`), 본문 곳곳에 `[GStreamer](GStreamer)` 링크 구문(`'help [GStreamer](GStreamer'` 닫는 괄호 누락 포함)과 `"videocapture"`·`"videostream"`·`"harddisc-recording"`·`"ROI's"`·`"behaviour"`·`"Choose this options carefully."`·`"explicitely"`·`"‘‘check your filtered caps, if any.’’"`·`"allows to create"`·`"doesn't allow to use"` 표기가 나타납니다.
- **[역주]** (1) 공식 웹사이트 HTML 렌더링 과정에서 `[GStreamer](GStreamer)` 마크다운 링크가 본문 여러 곳에 그대로 노출되어 있으며, `help` 안내 문구에는 닫는 괄호 `)`까지 빠진 `'help [GStreamer](GStreamer'`가 들어 있습니다. (2) `"explicitely"`는 `"explicitly"`의 철자 오타, `"Choose this options carefully."`는 수 불일치(`this option` 또는 `these options`), `"ROI's"`는 복수형 아포스트로피 오용(`ROIs`)입니다. (3) `"specified  movie file"`에 이중 공백이 있고, `"videocapture"`·`"videostream"` 붙여 쓰기, `"harddisc-recording"`·`"behaviour"`(영국식)와 `"color"`(미국식) 혼용, `"allows to ..."` 비표준 용법, `‘‘...’’` 중복 따옴표가 원문에 그대로 있습니다.

## 인자 요약

| 인자 | 기본값 | 핵심 역할 |
|---|---|---|
| `windowPtr` | (필수) | 비디오를 캡처할 **온스크린 창** 핸들 |
| `deviceIndex` | `0` | 캡처 장치 선택(`0` 이상 일반 장치, 음수 숨겨진 장치, `-9` 사용자 GStreamer 파이프라인) |
| `roirectangle` | 장치 최대 크기 | 캡처 해상도 요청(`[0 0 width height]`) 또는 관심 영역 크롭(`[left top right bottom]`) |
| `pixeldepth` | 장치 기본 형식 | 캡처 **텍스처**의 채널/픽셀 형식(`1`~`6`) |
| `numbuffers` | 하드웨어별 최적값(`미확인`) | 내부 비디오 버퍼 개수 |
| `allowfallback` | `1` (허용) | 고성능 모드 불가 시 저효율 폴백 경로 허용 여부 |
| `targetmoviename` | 미지정(녹화 안 함) | 캡처 영상을 저장할 동영상 파일명(`:CodecType=xxx` 등 옵션 확장 가능) 또는 숨겨진 장치 이름/ID |
| `recordingflags` | `0` | 디스크 녹화 및 캡처 동작 제어 비트 플래그(`0`~`8192`) |
| `captureEngineType` | `DefaultVideoCaptureEngine` 전역 설정 → 미지정 시 GStreamer | 비디오 캡처 엔진 선택(`1`: libdc1394-V2, `3`: GStreamer) |
| `bitdepth` | `8` (`8 bpc`) | 채널당 색상/휘도 비트 해상도 |

## 주요 인자 세부 설명

### 1. `deviceIndex` (기본값 `0`)

- 생략하면 `0`으로 설정되어 시스템에 연결된 첫 번째 캡처 장치를 사용합니다.
- `Screen('VideoCaptureDevices')` 호출로 시스템의 전체 캡처 장치 목록을 조회하고, 거기 표시되는 양수 `deviceIndex` 값으로 특정 장치를 선택할 수 있습니다.
- **자동 탐지되지 않는 숨겨진 장치**: 장치 유형과 고유 식별자를 확인한 뒤 **음수 `deviceIndex`**를 전달하고, 장치 이름 또는 ID 문자열을 `targetmoviename` 인자나 `Screen('SetVideoCaptureParameter')`의 `'SetNextCaptureBinSpec='` 옵션으로 넘깁니다.
- **특수값 `-9`**: `gst-launch` 형식의 `'SetNextCaptureBinSpec='` 문자열로 새 GStreamer 비디오 캡처 bin을 만들어 비디오 소스로 연결합니다. 이를 통해 임의의 GStreamer 비디오 캡처 파이프라인을 구성할 수 있습니다.

### 2. `roirectangle`

- 생략하면 캡처 장치가 제공하는 최대 크기의 이미지를 반환합니다.
- **`[0 0 width height]`**: 관심 영역(ROI) 크롭이 아니라, 기본 최대 해상도 대신 **`width × height` 픽셀 캡처 해상도**를 요청합니다.
- **`[left top right bottom]`**: 최대 해상도 캡처를 유지한 채 지정한 사각형 부분 영역으로 이미지를 크롭합니다.
  - 원문 그대로: `"defined by the given left, right, top and bottom borders"`라고 서술되어 있습니다.
  - **[역주]** 앞 문장의 벡터 형식은 `[left top right bottom]`인데 설명에서는 경계 순서를 `left, right, top and bottom`으로 나열했습니다. 실제 인자 순서는 `[left top right bottom]`입니다.
- 기본적으로 ROI는 반환되는 라이브 비디오 이미지에만 적용되고 녹화 파일에는 적용되지 않습니다(`recordingflags`의 `512`, `1024`로 변경 가능).
- 실제 적용되는 ROI는 캡처 장치 성능에 따라 요청값과 다를 수 있습니다.

### 3. `pixeldepth`

캡처된 **텍스처**의 레이어(채널/포맷)를 요청합니다. 장치마다 지원 형식이 달라 일부 설정은 무시될 수 있으며, 기본값은 장치가 기본 제공하는 형식입니다.

| 값 | 형식 및 성능 특성 |
|---|---|
| `1` | Luminance(휘도) 이미지 |
| `2` | Luminance + Alpha 이미지 |
| `3` | RGB 이미지 |
| `4` | RGB + Alpha 이미지 |
| `5` | YCBCR 인코딩. 지원하는 캡처 장치·그래픽 카드 조합에서 매우 효율적이며 CPU 부하 감소와 더 높은 프레임률을 기대할 수 있음 |
| `6` | I420 (`YUV-I420`). 최신 그래픽 카드 대부분에서 지원되며 환경에 따라 성능 이점 가능 |

- 매우 빠른 컬러 이미지 캡처가 필요하면 `4`, `5`, `6`을 각각 시험해 현재 시스템에서 가장 성능이 좋은 형식을 선택하는 것이 권장됩니다.

### 4. `numbuffers`, `allowfallback`, `targetmoviename`

- **`numbuffers`**: 내부 비디오 버퍼 수를 지정합니다. 생략하면 일반 사용 환경에서 해당 하드웨어에 최적인 값이 자동 선택됩니다.
- **`allowfallback` (기본값 `1`)**: `1`이면 하드웨어나 OS 설정상 고성능 캡처 모드를 사용할 수 없을 때 덜 효율적인 폴백(fallback) 경로 사용을 허용합니다.
- **`targetmoviename`**:
  - 파일명을 지정하면 캡처된 비디오를 파일시스템의 해당 동영상 파일로 녹화합니다(기본 비디오 코덱 사용).
  - 특정 코덱을 쓰려면 파일명 뒤에 `:CodecType=xxx`(`xxx`는 코덱 숫자 ID 또는 이름)를 덧붙입니다.
  - 녹화 세부 조정 옵션은 `help VideoRecording`을 참고합니다.

### 5. `recordingflags` (기본값 `0`)

하드디스크 녹화 및 캡처 동작을 제어합니다. 모든 엔진·카메라·OS가 모든 플래그를 지원하지는 않으며, 미지원 플래그는 조용히 무시됩니다. 현재 대부분 플래그는 **GStreamer**에서만 지원됩니다.

| 값 | 동작 및 주의사항 |
|---|---|
| `0` (기본값) | 비디오만 녹화 |
| `1` (또는 `1+2`) | 먼저 시스템 메모리에 녹화했다가 캡처 종료 후 동영상 파일로 저장. 높은 캡처 프레임률에 유리하나 RAM 용량에 의해 녹화 시간이 제한됨. **원인 불명의 PTB 멈춤(hang) 및 충돌(crash)을 유발할 수 있어 사용 비권장** |
| `2` | 오디오 트랙도 함께 녹화 |
| `4` | 캡처 데이터를 반환하지 않고 디스크 녹화만 수행 |
| `8` | 실시간성 개선용 일부 호출을 생략(일부 코덱으로 디스크 녹화 시 문제가 생길 수 있음) |
| `16` | 무거운 작업 대부분을 별도 병렬 백그라운드 스레드에서 수행(멀티코어 활용 향상) |
| `32` | 캡처 비디오에서 **텍스처**를 생성할 때 일반 품질 대신 최고 품질 코덱 선택 시도 |
| `64` | 캡처 타임스탬프를 기본 `GetSecs()` 시간 기준 대신 비디오 엔진 시간 기준(예: 캡처 시작 후 경과 시간 또는 동영상 내 녹화 시간)으로 반환 |
| `128` | 순수 라이브 캡처 모드에서도 `videorate` 변환기 강제 사용(기본값은 녹화 활성 시에만 사용, `8192` 지정 시 제외). 카메라 프레임률이 낮으면 중복 프레임을 삽입하고, 과부하·인코딩 지연 시 프레임을 드롭하며, 미세 변동은 타임스탬프를 보정해 일정 프레임률·오디오-비디오 동기화·부드러움을 보장. 단, 녹화 내용과 반환 타임스탬프가 실제 캡처 타이밍이 아닌 보정된(beautified) 값일 수 있어 순수 라이브 캡처에서는 기본 꺼짐 — 신중히 선택 필요 |
| `256` | 라이브 캡처 + 녹화 병행 모드에서 프레임률 변환을 녹화 스트림에만 한정하고, 라이브 캡처에는 거의 조작되지 않은 실제 타이밍을 제공(기본값은 녹화 활성 시 녹화와 라이브 피드백 모두에 적용) |
| `512` | `roirectangle` ROI를 녹화 비디오에도 적용(미지정 시 `Screen('GetCapturedImage', ...)` 라이브 비디오에만 적용) |
| `1024` | `Screen('GetCapturedImage', ...)`가 반환하는 라이브 비디오에 대한 ROI 적용 비활성화 |
| `2048` | 비디오 **텍스처**를 오프스크린 창, `Screen('TransformTexture')`, 또는 사용자 정의 GLSL **셰이더** 그리기에 적합한 형식으로 즉시 변환 요청(보통 첫 사용 시 자동 변환되지만 명시적 요청으로 성능·편의 이점 가능) |
| `4096` | 일부 성능 최적화(filter-caps 설정) 적용 요청. 일부 카메라가 `'check your filtered caps, if any.'` 오류로 동작을 거부할 수 있음. 생략(기본) 시 약간의 성능 저하가 있으나 문제가 있는 카메라에서 더 안정적 |
| `8192` | 녹화 시에도 `videorate` 변환기를 전혀 사용하지 않도록 요청 |

### 6. `captureEngineType`

비디오 소스에 사용할 캡처 엔진을 선택합니다. 생략하면 `Screen('Preference', 'DefaultVideoCaptureEngine')` 전역 설정을 따르며, 그 설정도 없으면 **GStreamer**가 기본 선택됩니다. 현재 허용값은 `1`과 `3`입니다.

| 값 | 엔진 | 특징 및 지원 플랫폼 |
|---|---|---|
| `1` | Firewire / IIDC (`libdc1394-V2`) | Firewire(IEEE-1394) 또는 USB-3 `USBVision`으로 연결된 IIDC-1.x 표준 고성능 머신비전 카메라 전용. GStreamer 대비 훨씬 높은 유연성과 성능(연결 카메라 자유 선택, 다수 카메라 동시 운용, 저지연, 고프레임률, 높은 신뢰성, 정밀 타임스탬핑, gain·shutter·exposure·trigger 등 저수준 기능 제어). **오디오 녹음 미지원**. Linux 지원, MacOSX 제한적 지원, MS-Windows 미지원 |
| `3` | GStreamer | 모든 OS 지원, 비디오 및 오디오 녹화 지원. 대부분 표준 용도의 기본 권장 엔진. 설치·설정은 `help GStreamer` 참고 |

### 7. `bitdepth` (기본값 `8` bpc)

- 채널당 색상 또는 휘도 비트 해상도(`bpc`)를 요청합니다. 생략 시 기본값은 **`8 bpc`**(`1`바이트, 전통적인 `256`단계 강도)입니다.
- `8`보다 작은 값은 지원되지 않으며 `8 bpc`로 올림 처리됩니다.
- 미지원 값을 요청하면 엔진이 요청값 이상이면서 지원하는 가장 낮은 값을 선택하려 시도합니다.
- `libdc1394` 엔진(IIDC Firewire/USB 머신비전 카메라)은 지원 카메라에서 `> 8 bpc`를 지원합니다. GStreamer 엔진은 항상 `8 bpc`를 지원하며, 지원 카메라에서는 `16 bpc`도 지원할 수 있습니다.
- **대역폭·메모리 경고**: `> 8 bpc`를 요청하면 비디오 버스 대역폭이 **2배**, 프레임당 메모리 사용량이 **2~4배**로 크게 증가하므로 주의해서 사용해야 합니다.

## 원문 미확인 사항

- `deviceIndex`에 `-9` 외 다른 음수 값을 사용할 때의 장치 유형별 세부 규칙: `미확인`
- `numbuffers`의 하드웨어별 구체적 기본값: `미확인`
- `allowfallback=0` 설정 시 고성능 모드 불가 상황의 반환값·오류 동작: `미확인`
- `recordingflags`의 미기재 비트 값 및 상충 플래그 조합(예: `128` + `8192`) 시 우선순위: `미확인`
- `captureEngineType`에 `1`, `3` 외 값을 전달했을 때의 동작: `미확인`

## 관련 함수

- `CloseVideoCapture`, `StartVideoCapture`, `StopVideoCapture`, `GetCapturedImage`
