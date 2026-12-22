# Screen('GetImage')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-GetImage
- **확인 날짜**: 2026-12-23
- **번역 범위**: 공식 `Screen('GetImage')` 문서 전체 요약·재구성 (창/텍스처 이미지 읽기, 비동기 `Flip` 중 호출 제약, `rect`·`bufferName`·`floatprecision`·`nrchannels` 옵션, 이미징 파이프라인·스테레오·OpenGL-ES 환경 주의사항). 단, `rect`의 HiDPI/Retina 좌표 기준, HDR/부동소수점 버퍼의 `0.0~1.0` 범위 초과 값 클램핑 여부, 텍스처 대상 부분 영역 복사 제약은 원문 미기재(`미확인`).

## 개요

`Screen('GetImage')`는 **온스크린 창**, 오프스크린 창, 또는 **텍스처**의 이미지를 MATLAB/Octave 행렬로 느리게 복사해 가져옵니다. 기본적으로 3채널 RGB 형식의 `uint8` 배열을 반환합니다.

```matlab
imageArray=Screen('GetImage', windowPtr [,rect] [,bufferName] [,floatprecision=0] [,nrchannels=3])
```

## 인자 및 기본값

| 인자 | 기본값 | 설명 |
|---|---|---|
| `windowPtr` | (필수) | 이미지를 읽어 올 **온스크린 창**, 오프스크린 창, 또는 **텍스처** 핸들 |
| `rect` | 창 전체 | 복사할 사각형 하위 영역. 반드시 창 내부에 완전히 포함되어야 하며, 벗어나면 오류로 중단됨 |
| `bufferName` | `'frontBuffer'` (**온스크린 창** 기준) | 이미지를 읽어 올 버퍼 이름. 오프스크린 창과 **텍스처**에서는 의미가 없어 조용히 무시됨 |
| `floatprecision` | `0` | `0`이면 `uint8` 배열, `1`이면 `double` 정밀도 행렬 반환 |
| `nrchannels` | `3` | 반환할 색상 채널 수 (`1`, `2`, `3`, `4`) |

## 비동기 `Flip` 중 호출 제약 및 `uint8` 연산 주의

- **비동기 `Flip` 대기 중 금지**: `Screen('AsyncFlipBegin')`으로 비동기 `Flip`이 대기 중인 **온스크린 창**에 대해 `Screen('GetImage')`를 호출하는 것은 허용되지 않습니다. 먼저 해당 `Flip`을 완료해야 합니다.
- **다른 창/텍스처 읽기**: 비동기 `Flip` 진행 중에 다른 **온스크린 창**, 오프스크린 창, 또는 **텍스처**에서 이미지를 읽어 오는 것은 가능하지만, 성능에 큰 악영향을 주므로 권장되지 않습니다.
- **`uint8` 수치 연산 주의**: MATLAB/Octave는 `uint8` 배열에 대한 산술 연산 시 오류를 발생시킬 수 있으므로 `double`로 변환해 사용해야 합니다(예: `imageArray/255`는 오류, `double(imageArray)/255`는 정상).

## `bufferName` 버퍼 종류와 동작

### 주요 버퍼 옵션

- **`'frontBuffer'` (기본값)**: 현재 그래픽 카드 비디오 출력을 통해 디스플레이 장치로 전송되고 있는 영상을 반환합니다.
- **`'backBuffer'`**: 더블 버퍼링이 활성화된 경우 다음 `Screen('Flip')` 호출 후 피험자가 보게 될 영상을 반환합니다.
- **프레임 순차 스테레오(frame-sequential stereo) 버퍼**:
  - 전면 버퍼: `'frontLeftBuffer'`(좌안), `'frontRightBuffer'`(우안)
  - 후면 버퍼(더블 버퍼링 시): `'backLeftBuffer'`(좌안), `'backRightBuffer'`(우안)
- **`'drawBuffer'`**: Psychtoolbox 이미징 파이프라인이 활성화된 경우, 파이프라인 후처리 전의 **미처리 백버퍼(unprocessed backbuffer)** 내용을 반환합니다.
  - 원문 그대로: `ie. before processing by the pipeline`
  - **[역주]** 원문에 `"i.e."`의 두 번째 마침표가 빠진 `"ie."` 표기가 쓰였습니다(아래 `floatprecision` 문단의 `"ie. more than 8bpc framebuffer"`에서도 동일).
- **`'aux0Buffer'` ~ `'aux3Buffer'`**: OpenGL AUX 버퍼 0~3의 내용을 반환합니다. 주로 PTB 내부 디버깅용이며, 정확히 알지 못한 채 조회하면 스크립트가 충돌(crash)합니다.

### 이미징 파이프라인·스테레오·OpenGL-ES 주의사항

- **최종 출력 버퍼의 크기·형식 변화**: `'frontBuffer'`·`'backBuffer'` 및 그 스테레오 변형 버퍼는 시스템 프레임버퍼에 실제로 인코딩되어 비디오 출력으로 전송되는 최종 영상을 반환합니다. 여기에는 Retina 디스플레이 처리, 기하학적 변환, 색상 변환, 일부 감마 보정, 스테레오 후처리, Bits#/Datapixx용 특수 픽셀 인코딩 등 이미징 파이프라인 후처리 결과가 반영되므로, **온스크린 창**에 직접 그린 내용과 크기·형식이 다를 수 있습니다.
- **이미징 파이프라인에서 `'backBuffer'` 갱신 시점**: 이미징 파이프라인이 활성화되어 있을 때는 `Screen('Flip')`, `Screen('AsyncFlipBegin')`, 또는 `Screen('DrawingFinished')`를 호출한 뒤에 `'backBuffer'`를 조회해야 최신 결과를 얻을 수 있으며, 그렇지 않으면 오래된(stale) 결과가 반환될 수 있습니다.
- **자체 구현(homegrown) 프레임 순차 스테레오 주의**: `Screen('Flip')`이나 `Screen('DrawingFinished')` 호출 후 `'backLeftBuffer'`·`'backRightBuffer'` 조회는 잘 정의되지만, `'frontLeftBuffer'`·`'frontRightBuffer'`·`'frontBuffer'`를 조회하면 좌/우 스테레오 영상 배정이 사실상 우연에 맡겨져 좌·우 버퍼 영상이 뒤바뀔 수 있습니다.
  - 원문 그대로: `you may get accidentally swapped left- and rightBuffer images!`
  - **[역주]** 원문에 `"left- and rightBuffer images"`로 하이픈 표기와 카멜 케이스(`rightBuffer`)가 혼용되어 있습니다(문맥상 `"leftBuffer and rightBuffer images"` 또는 `"left- and right-buffer images"`).
- **OpenGL-ES 임베디드 그래픽 하드웨어 제약**: `'backBuffer'`와 `'drawBuffer'`를 제외한 모든 `bufferName` 설정은 무시되며, 항상 `'drawBuffer'` 또는 `'backBuffer'`에서 데이터를 읽습니다. 이는 임베디드 하드웨어의 불가피한 시스템 제약입니다.

## `floatprecision` 및 `nrchannels`

- **`floatprecision = 1`**: `uint8` 대신 `double` 정밀도 행렬을 반환합니다. 일반 이미지 데이터는 `0~255` 대신 **`0.0`~`1.0`** 정규화 범위로 반환됩니다.
  - 부동소수점 읽기는 부동소수점 정밀도 **텍스처**나 오프스크린 창을 읽거나, 이미징 파이프라인이 활성화된 HDR 모드(`8bpc` 초과 프레임버퍼)에서 프레임버퍼를 읽을 때만 이점이 있습니다.
  - OpenGL-ES 하드웨어에서는 부동소수점 프레임버퍼만 `'floatprecision'` 읽기를 지원합니다.
- **`nrchannels`** (기본값 `3`):
  - `1`: Red / 휘도(Luminance) 전용
  - `2`: Red + Green 또는 Luminance + Alpha (**OpenGL-ES 하드웨어에서는 미지원**)
  - `3`: RGB (기본값)
  - `4`: RGBA

## 원문 미확인 사항

- Retina / HiDPI 스케일링이나 이미징 파이프라인 후처리로 버퍼 크기가 달라질 때 `rect`의 좌표계 기준(논리 창 좌표 vs 최종 프레임버퍼 픽셀 좌표): `미확인`
- `floatprecision = 1`일 때 HDR·부동소수점 버퍼의 `0.0~1.0` 범위 초과 값 또는 음수 값의 클램핑 여부: `미확인`
- `windowPtr`가 **텍스처**일 때 `rect`로 부분 영역을 지정하는 데 추가 제약이 있는지 여부: `미확인`

## 관련 함수

- `PutImage`, `CopyWindow`, `CreateMovie`, `FinalizeMovie`
