# Screen('OpenMovie')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-OpenMovie
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('OpenMovie')` 문서 전체 요약·재구성 (반환 속성 및 HDR 정적 메타데이터, `async` 비동기 로딩·큐잉·프레임 드롭 제어, `preloadSecs`, `specialFlags1`, `pixelFormat`, `maxNumberThreads`, `movieOptions`). 단, `async` 플래그 조합 세부 동작 및 `pixelFormat` `7`·`8`의 구체적 차이 등은 원문 미기재(`미확인`).

## 개요

`Screen('OpenMovie')`는 온스크린 창 `windowPtr`에서 재생할 멀티미디어 파일 `moviefile`을 열고, 성공 시 동영상 핸들 `moviePtr`을 반환합니다. 시스템에 **GStreamer** 멀티미디어 프레임워크가 설치되어 있어야 합니다.

```matlab
[ moviePtr [duration] [fps] [width] [height] [count] [aspectRatio] [hdrStaticMetaData]]=Screen('OpenMovie', windowPtr, moviefile [, async=0] [, preloadSecs=1] [, specialFlags1=0][, pixelFormat=4][, maxNumberThreads=-1][, movieOptions]);
```

- 원문 그대로: 시스템에 `[GStreamer](GStreamer)` 멀티미디어 프레임워크가 설치되어 있어야 하며, `"multimediafile"`을 열고 `"videoframes"`·`"inbetween"`·`"usercode"`·`"videocapture"`처럼 붙여 쓴 표기가 원문 곳곳에 등장합니다.
- **[역주]** (1) 공식 웹사이트 HTML 렌더링 과정에서 `[GStreamer](GStreamer)` 마크다운 링크 구문이 그대로 노출된 부분이 본문 여러 곳에 있습니다. (2) 시그니처의 출력부 대괄호 앞 공백(`[ moviePtr ...`) 및 선택 인자 대괄호 사이 공백 누락(`][`)과 본문의 띄어쓰기 누락(`multimediafile`, `videoframes`, `inbetween`, `usercode`, `videocapture`)은 원문 표기 그대로입니다.

## 반환값

| 반환값 | 설명 |
|---|---|
| `moviePtr` | 열린 동영상 객체를 가리키는 핸들 |
| `duration` | 동영상 전체 재생 길이(초) |
| `fps` | 비디오 프레임이 시간상 선형 간격이라고 가정한 재생 프레임률. 비선형 프레임 간격을 쓰는 특수 포맷에서는 `fps`와 누락 프레임 검사 결과가 부정확할 수 있음 |
| `width`, `height` | 동영상 프레임 이미지의 너비와 높이 |
| `count` | 동영상의 전체 비디오 프레임 수. 직접 세어 구하므로 `count`를 요청하면 명령 실행 시간이 크게 늘어날 수 있음 |
| `aspectRatio` | 비디오 프레임 픽셀의 종횡비(정사각형 픽셀은 보통 `1.0`) |
| `hdrStaticMetaData` | HDR 정적 메타데이터 구조체(동영상에 HDR 메타데이터가 있고 시스템이 파싱을 지원할 때 반환; GStreamer `1.18` 이상 필요, 일부 코덱은 미지원) |

- **`hdrStaticMetaData` 세부 필드**:
  - `hdrStaticMetaData.Valid`: HDR 메타데이터가 있으면 `1`, 없거나 시스템이 파싱을 지원하지 않으면 `0`.
  - 그 외 HDR 속성은 `PsychHDR('HDRMetadata')` 형식과 호환됩니다(세부 사항은 `PsychHDR HDRMetadata?` 참고).
  - HDR 동영상 전용은 아니지만 GStreamer 코덱이 보고하는 추가 필드(`Colorimetry`, `LimitedRange`, `YUVRGBMatrixType`, `PrimariesType`, `EOTFType`, `Format`, `Depth`)도 함께 포함됩니다.

## 주요 선택 인자

### 1. `async` (기본값 `0`)

여러 동영상을 최소 지연으로 연속 재생하거나 프레임 드롭 동작을 제어합니다.

- **`1`**: 다른 동영상이 재생되는 동안 새 동영상을 백그라운드에서 미리 로드합니다. 충분한 시간이 지난 뒤 `async=0`으로 `Screen('OpenMovie')`를 다시 호출하면 유효한 재생 핸들을 받습니다.
- **`2`**: 모든 동영상이 이미지 크기·색 깊이·인코딩 형식·`fps`가 완전히 동일하고 길이와 내용만 다를 때 사용합니다. `preloadSecs` 자리에 이미 열린 동영상의 `moviePtr`을 전달하면 현재 재생 중인 동영상의 후속으로 `moviefile`을 대기열에 등록합니다(`async=1`보다 효율적이나 제약이 더 큼).
  - 원문 그대로: `"use an aync setting of 2"`로 표기되어 있습니다.
  - **[역주]** 원문에 `"aync"`(`async`의 오타)가 있습니다.
- **`4` (또는 `4`를 포함하는 값)**: 스크립트의 프레임 가져오기·표시가 느리거나 지연되더라도 오디오-비디오 동기화를 유지하기 위해 프레임을 자동 드롭하지 않습니다. 대신 스크립트가 제시 타임스탬프와 `GetSecs` 또는 `Screen('Flip')` 타임스탬프를 비교해 직접 오디오-비디오 동기화와 프레임률을 제어해야 합니다. 장점으로는 재생 시작 후 엔진이 내부적으로 최대 `preloadSecs`초 분량의 비디오·오디오를 사전 디코딩·버퍼링할 수 있어 복잡한 영상의 부드러운 재생이나 고프레임률 재생에 유리할 수 있습니다.

### 2. `preloadSecs` (기본값 `1`)

- 최소 `preloadSecs`초 분량의 동영상을 미리 버퍼링하도록 요청합니다. 대부분 기본값(`1`)으로 충분하며, 실제 효과는 포맷·저장 매체·엔진에 따라 달라집니다.
- **`-1`**: 동영상 전체 버퍼링을 시도합니다. 긴 동영상에서는 메모리나 디스크 공간이 부족해져 재생 성능이 크게 나빠질 수 있으므로 주의해야 합니다.
  - **[역주]** 원문에 `"allows to ask"`(비표준 어법, `"allows you to ask"` 또는 `"lets you ask"`가 자연스러움)가 사용되었습니다.

### 3. `specialFlags1` (기본값 `0`, 값을 더해 조합)

| 값 | 동작 및 유의사항 |
|---|---|
| `1` | 코덱과 GPU가 지원하면 RGBA 대신 YUV 비디오 디코딩 사용(효율 향상 가능) |
| `2` | 오디오를 디코딩·사용하지 않음(효율 향상 가능). Linux에서 `PsychPortAudio`와 동영상 재생을 동시에 쓸 때 멈춤(hang) 방지를 위해 필요할 수 있음 |
| `4` | GPU 하드웨어 가속 비디오 디코딩 비활성화 시도. GStreamer `1.16` 이하에서는 실행 중인 Octave/MATLAB 세션의 현재 및 이후 모든 동영상에 적용되고, `1.18` 이상에서는 이번에 여는 동영상에만 적용됨 |
| `8` | 매우 느린 시스템에서 CPU 부하를 줄이기 위해 모든 B-Frame을 건너뛰도록 디코더에 요청(미지원 코덱에서는 조용히 무시) |
| `16` | 모든 비디오 **텍스처**를 오프스크린 창, `Screen('TransformTexture')`, 사용자 정의 GLSL **셰이더**에 바로 사용할 수 있는 형식으로 즉시 변환(기본은 일반 그리기 시 생략하고 필요할 때 지연 변환) |
| `32` | `Screen('PlayMovie')`의 `loop=1` 반복 재생 시 되감기 대신 끊김 없는(gapless) 재로딩 전략 사용 |
| `64` | `loop=1` 반복 재생 시 되감기에 세그먼트 시크(segment seek) 전략 사용 |
| `128` | `loop=1` 반복 재생 시 되감기 동안 비디오 파이프라인 플러시(flush) 요청 |
| `256` | 자동 디인터레이싱 방지(순수 그레이스케일 등 무손실 영상에서 내부 색 변환으로 미세 손실이 생기는 것을 방지) |
| `512` | Psychtoolbox 전용 16 bpc 고정밀 인코딩 형식 지정(`Screen('CreateMovie')` 또는 FireWire 비디오 캡처 코덱 문자열에 `UsePTB16BPC` 지정으로 생성). 1채널(그레이스케일) 또는 3채널(RGB)만 지원 |
| `1024` | 비디오 프레임을 원시 Bayer 센서 데이터로 간주해 재생 중 소프트웨어 디베이어링으로 RGB 변환. **`pixelFormat=1` 설정 필수**. `Screen('SetVideoCaptureParameter', -1, ...)`의 `'DebayerMethod'`·`'OverrideBayerPattern'`으로 방식과 패턴 선택 가능(기본값: 고속 최근접 이웃 디베이어링 + `RGGB` 배열) |

- 원문 그대로: 플래그 `4` 설명에 소문자 `"gpu"` 및 `"Octave/Matlab"`, 플래그 `8` 설명에 `"flag 8, in which case these flags are silently ignored"`, 플래그 `1024` 설명에 `"this movies video frames"`가 쓰였습니다.
- **[역주]** (1) `"flag 8"`(단수) 뒤에 `"these flags"`(복수)로 수가 일치하지 않습니다. (2) `"this movies"`에 소유격 아포스트로피(`this movie's`)가 빠져 있습니다. (3) 공식 상표 표기는 `MATLAB`, `GPU`입니다.

### 4. `pixelFormat` (SDR 기본값 `4`, HDR 기본값 `11`)

디코딩된 비디오 프레임의 픽셀 형식을 지정합니다. 미지원 형식을 요청하면 `Screen()`이 조건을 충족하는 가장 가까운 형식을 선택(성능·효율 저하 가능)하며, 적절한 대체가 불가능하면 오류로 중단합니다.

| 값 | 픽셀 형식 및 특징 |
|---|---|
| `1` | Luminance / 그레이스케일 |
| `2` | Luminance + Alpha |
| `3` | RGB (채널당 8비트) |
| `4` | RGBA8 (**SDR 온스크린 창 기본값**, 항상 지원) |
| `5` | YUV 4:2:2 packed(일부 그래픽 하드웨어) |
| `6` | YUV-I420 planar(지원 GPU에서 GLSL **셰이더**로 색 공간 변환) |
| `7` 또는 `8` | Y8-Y800 planar(GLSL **셰이더** 사용) |
| `9` | 16비트 Luminance |
| `10` | 16 bpc RGBA |
| `11` | 16 bpc RGB(**HDR 디스플레이 온스크린 창 기본값**; HDR-10 등 HDR/WCG 콘텐츠의 최대 16 bpc 정밀도, PQ 등 HDR 전달 함수 및 HDR 색 공간 처리) |

- **고속 재생 형식(`6`, `7`/`8`) 주의사항**: H264·HuffYUV 등에서 셰이더 지원 GPU로 고해상도 영상을 빠르게 재생할 때 유리합니다. 다만 셰이더 후처리를 사용하므로 이 형식의 **텍스처**에 직접 그리거나 `Screen('TransformTexture')`로 후처리하면 큰 오버헤드가 발생합니다. 또한 `Screen('DrawTexture')`에 사용자 셰이더를 붙이면 내장 색 변환 셰이더를 덮어쓰므로 색 공간 변환을 직접 구현해야 합니다.
- **[역주]** 원문에 `"a HDR display"`, `"a HDR display window"`, `"a HDR display monitor"`처럼 부정관사 `"a"`가 쓰였으나 발음상 `"an HDR"`이 맞습니다.

### 5. `maxNumberThreads` (기본값 `-1`)

멀티스레드 비디오 코덱이 사용할 최대 병렬 디코딩 스레드 수를 설정합니다(싱글스레드 코덱에는 영향 없음).

- **기본값(`-1` / 미지정)**: 코덱 기본 동작에 맡깁니다(문제가 있는 포맷에서도 가장 안전한 선택).
- **`0`**: 현재 컴퓨터에 최적인 스레드 수를 코덱이 자동 선택합니다(고해상도·고프레임률 멀티코어 재생에서 성능 향상 가능).
- **양의 정수 `n` (`n > 0`)**: 최대 `n`개 스레드만 사용하도록 제한합니다(다른 타이밍 민감 작업용 CPU 코어를 남기고 싶을 때 유용).
- 원문 그대로: `"A number n greater zero"`, `"allows to set"`, `"The most safe choice"`로 서술되어 있습니다.
- **[역주]** `"greater zero"`는 `"greater than zero"`의 `"than"` 누락이며, `"The most safe choice"`는 `"The safest choice"`가 자연스럽습니다.

### 6. `movieOptions`

추가 재생 옵션을 `keyword=value` 쌍으로 지정하는 문자열입니다. 여러 옵션을 함께 쓸 때는 콜론 세 개(`:::`)로 구분합니다.

- **`OverrideEOTF=eotfID`**: 감지된 동영상 EOTF 전달 함수를 `eotfID`로 덮어씁니다.
  - 예: `OverrideEOTF=14` → GStreamer EOTF `14`(`GST_VIDEO_TRANSFER_SMPTE2084`, HDR PQ), `OverrideEOTF=15` → GStreamer EOTF `15`(`GST_VIDEO_TRANSFER_ARIB_STD_B67`, HDR HLG).
  - 현재 **`pixelFormat=11`에서만 허용**되며 그 외 형식에서는 거부됩니다. 주로 GStreamer `1.18.0` 미만에서 HDR 영상을 재생해 EOTF를 자동 감지하지 못할 때만 필요합니다.
- **`AudioSink=GStreamerSinkSpec`**: 오디오 출력 대상과 파라미터를 `gst-launch` 형식으로 지정합니다.
  - 기본값은 `autoaudiosink`(시스템·사용자 설정 기반 자동 선택).
  - 예: `'AudioSink=pulsesink device=MyCardsOutput1'`(Linux PulseAudio에서 특정 출력 장치 지정).
  - `Screen` verbosity 레벨을 `4` 이상으로 설정하면(지원 OS에서) 재생 종료 시 실제 사용된 오디오 출력이 표시되어 소리 출력 디버깅에 도움이 됩니다.
  - **[역주]** 원문에 `"a audio sink plugin"`(`an audio sink plugin`이 맞음)과 `"allows to customize"`가 있습니다.

## 원문 미확인 사항

- `async` 값 `1`·`2`와 `4`를 비트 합산으로 조합했을 때의 세부 동작 및 음수 등 미기재 값 처리: `미확인`
- `pixelFormat` `7`과 `8` 사이의 구체적인 차이점: `미확인`
- `OverrideEOTF`의 `14`, `15` 외 전체 `eotfID` 목록 및 `movieOptions`의 기타 미기재 키워드: `미확인`
- `moviefile`에 네트워크 스트림 URL 또는 상대 경로를 전달할 때의 세부 지원 범위: `미확인`

## 관련 함수

- `CloseMovie`, `PlayMovie`, `GetMovieImage`, `GetMovieTimeIndex`, `SetMovieTimeIndex`
