# Screen('CreateMovie')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-CreateMovie
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('CreateMovie')` 문서 전체 요약·재구성 (3단계 동영상 생성 절차, 프레임 크기·`frameRate` 시간 분해능, `movieOptions`·`EncodingQuality`·`UsePTB16BPC`, `numChannels`, `bitdepth`, OpenGL vs OpenGL-ES 제약 및 손실 코덱 검증 안내). 단, `movieOptions` 다중 옵션 구분자·전체 키워드 목록, 기존 파일 덮어쓰기 동작 등은 원문 미기재(`미확인`).

## 개요

`Screen('CreateMovie')`는 지정한 파일명 `movieFile`과 인코딩 옵션 `movieOptions`로 새 동영상 파일을 생성하고, 파일 핸들 `moviePtr`을 반환합니다. 현재는 **단일 트랙(single-track) 비디오 인코딩**만 지원하며, 오디오 트랙 추가 방법은 `Screen AddAudioBufferToMovie?`를 참고합니다.

```matlab
moviePtr = Screen('CreateMovie', windowPtr, movieFile [, width][, height][, frameRate=30][, movieOptions][, numChannels=4][, bitdepth=8]);
```

- 원문 그대로: 시그니처에 선택 인자 대괄호가 공백 없이 이어져 있으며(`][`), 본문에서는 `movieOptions`를 소문자 `'movieoptions'`로 표기하고 `[GStreamer](GStreamer)` 링크 구문과 `"textstring"`·`"allows to define"`·`"ie."`·`"less bits"` 표현이 등장합니다.
- **[역주]** (1) 시그니처의 `][` 사이 공백 누락과 본문의 `'movieoptions'` 소문자 불일치는 원문 표기 그대로입니다. (2) 공식 웹사이트 HTML 렌더링 과정에서 `[GStreamer](GStreamer)` 마크다운 링크 구문이 그대로 노출되어 있습니다. (3) `"textstring"`은 `"text string"`, `"allows to define"`은 `"allows defining"`, `"ie."`는 `"i.e."`, `"less bits"`는 가산 명사 기준 `"fewer bits"`가 표준 표기입니다.

## 동영상 생성 3단계 절차

1. `Screen('CreateMovie')`로 새 동영상을 만들고 인코딩 옵션을 정의합니다.
2. `Screen('AddFrameToMovie')` 등의 호출로 비디오 및 오디오 데이터를 동영상에 추가합니다.
3. `Screen('FinalizeMovie')`를 호출해 동영상을 마무리하고 닫습니다.

## 인자

### 필수 인자

| 인자 | 설명 |
|---|---|
| `windowPtr` | 동영상 생성 기준이 되는 창 핸들(`width`·`height` 생략 시 이 창의 크기를 기본값으로 사용) |
| `movieFile` | 새로 생성할 동영상 파일명(경로) |

### 선택 인자

원문은 아래 선택 인자들이 모두 합리적인 기본값을 가진다고 안내합니다.

| 인자 | 기본값 | 설명 |
|---|---|---|
| `width` | `windowPtr` 창의 너비 | 동영상 비디오 프레임의 너비(픽셀) |
| `height` | `windowPtr` 창의 높이 | 동영상 비디오 프레임의 높이(픽셀) |
| `frameRate` | `30` (fps) | 동영상 재생 프레임률이자 단일 프레임 지속 시간의 분해능(`1 / frameRate`초) |
| `movieOptions` | 미지정(`미확인`) | `keyword=parm` 쌍으로 추가 옵션을 지정하는 문자열 |
| `numChannels` | `4` | 인코딩할 이미지 채널 수(`1`, `3`, `4`) |
| `bitdepth` | `8` (`8 bpc`) | 채널당 색상·휘도 비트 해상도(`8` 또는 OpenGL에서 `16`) |

## 주요 선택 인자 세부 설명

### 1. `frameRate` (기본값 `30`)

- 기술적으로는 단순 재생 프레임률이라기보다, 단일 동영상 프레임의 표시 지속 시간을 지정할 수 있는 **시간 분해능(`1 / frameRate`초)**입니다.
- `Screen('AddFrameToMovie')` 호출 시 선택 인자 `frameDuration`(기본값 `1`)으로 각 프레임의 표시 시간을 `frameDuration / frameRate`초로 정하며, `frameRate`가 이 분수의 분모가 됩니다.
- `frameDuration`을 기본값 `1`로 유지하면 일반적인 동영상 재생 프레임률(`frameRate`)과 동일하게 동작합니다.
- **[역주]** 이 문서 본문에서는 `AddFrameToMovie`의 인자명을 `'frameDuration'`(카멜 표기)으로 적었으나, 실제 `Screen('AddFrameToMovie')` 공식 문서에서는 소문자 `'frameduration'`으로 표기합니다.

### 2. `movieOptions` (본문 표기: `'movieoptions'`)

- `keyword=parm` 쌍으로 추가 인코딩 파라미터를 지정하는 텍스트 문자열입니다.
- GStreamer 기반 동영상 쓰기에서는 GStreamer 비디오 녹화와 동일한 옵션을 사용할 수 있으며, 지원 옵션과 팁은 `help VideoRecording`을 참고합니다.
- 특정 구현체나 코덱이 알지 못하는 키워드는 경고 없이 조용히 무시됩니다.
- 원문에서 직접 확인된 키워드:
  - **`EncodingQuality=x`**: 인코딩 품질을 `0.0`(최저 품질) ~ `1.0`(최고 품질) 범위로 지정합니다. 기본값은 `0.5`(보통 품질)이며, `1.0`은 대체로 무손실에 가까운(near-lossless) 인코딩을 제공합니다.
  - **`UsePTB16BPC`**: `1`채널 또는 `3`채널 모드에서 PTB 자체 독점 `16 bpc` 형식을 사용하도록 지정합니다. 이 형식으로 저장된 파일은 PTB 자체 동영상 재생 함수로만 읽을 수 있으며 외부 소프트웨어에서는 읽을 수 없습니다.

### 3. `numChannels` (기본값 `4`)

- **OpenGL** 그래픽 하드웨어에서는 `1`, `3`, `4`를, **OpenGL-ES** 하드웨어에서는 `3`, `4`만 지정할 수 있습니다.
  - `1`: 빨강(Red) / 회색조(Grayscale) 단일 채널
  - `3`: RGB
  - `4`: RGBA(알파 채널 포함)
- 모든 비디오 코덱이 순수 `1`채널 데이터나 알파 채널이 포함된 RGBA 인코딩을 지원하는 것은 아닙니다.
  - 적합하지 않은 코덱을 선택하면 동영상 쓰기가 실패하거나 지원하지 않는 채널(예: 알파 채널)이 조용히 버려질 수 있습니다.
  - `1`채널 저장을 지원하지 않는 코덱은 Red/Grayscale 데이터를 RGB 세 채널 모두에 복제해 저장할 수 있으며, 이 경우 데이터 손실은 없지만 파일 크기가 커집니다.
- 기본값은 시스템에서 `4`채널 RGBA 데이터를 요청해 코덱 지원에 따라 RGBA 또는 RGB로 인코딩하는 것입니다.

### 4. `bitdepth` (기본값 `8` bpc)

- 채널당 색상/강도 해상도(bits per component, `bpc`)를 지정합니다. 기본값은 `8 bpc`입니다.
- **OpenGL** 그래픽 하드웨어(OpenGL-ES 제외)는 `16 bpc` 이미지 리드백(readback)도 지원합니다.
- 다만 모든 코덱이 `8 bpc`를 초과하는 색상·휘도 정밀도를 인코딩할 수 있는 것은 아니므로, `16 bpc` 인코딩은 실패하거나 `8 bpc` 이하로 정밀도가 조용히 낮아질 수 있습니다.
- 고정밀 `16 bpc`가 필요하면 `1` 또는 `3`채널 모드에서 `movieOptions`에 `UsePTB16BPC`를 지정할 수 있습니다(PTB 전용 재생 포맷).

## 하드웨어 제약 및 손실 코덱 주의사항

- 임베디드 **OpenGL-ES** 그래픽 하드웨어는 반환할 수 있는 이미지 데이터 형식이 일반 OpenGL보다 더 제한적입니다.
- 대부분의 비디오 코덱은 파일 크기나 네트워크 대역폭을 줄이기 위해 육안으로는 쉽게 구분되지 않는 방식으로 색상·공간 정밀도를 의도적으로 버리는 **손실(lossy) 코덱**입니다.
- 높은 충실도(high fidelity)가 필요한 실험이라면 선택한 코덱과 파라미터 조합으로 동영상을 인코딩한 뒤 다시 디코딩해 원본 데이터와 대조 검증하는 것이 안전합니다.

## 원문 미확인 사항

- `movieOptions`에 여러 `keyword=parm` 쌍을 함께 전달할 때의 구분자 형식 및 `EncodingQuality`·`UsePTB16BPC` 외 지원 키워드 전체 목록(`help VideoRecording` 참조 필요): `미확인`
- `movieOptions` 생략 시 기본 코덱·컨테이너 형식 및 기존 동일 이름 파일 덮어쓰기 동작: `미확인`
- `bitdepth`에 `8`·`16` 외 값을 전달하거나 `numChannels=4`와 `UsePTB16BPC`를 조합했을 때의 동작: `미확인`

## 관련 함수

- `FinalizeMovie`, `AddFrameToMovie`, `CloseMovie`, `PlayMovie`, `GetMovieImage`, `GetMovieTimeIndex`, `SetMovieTimeIndex`
- 참고(본문 언급): `Screen('AddAudioBufferToMovie')`
