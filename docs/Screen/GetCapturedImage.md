# Screen('GetCapturedImage')

- **원문 URL**: https://psychtoolbox.org/docs/Screen-GetCapturedImage
- **확인 날짜**: 2026-12-24
- **번역 범위**: 공식 `Screen('GetCapturedImage')` 문서 전체 요약·재구성 (캡처 이미지 획득 및 **텍스처** 반환, `waitForImage` 0~4 모드, `oldTexture` 재활용, `specialmode` 1·2·4·8·16·32 옵션, `capturetimestamp`·`droppedcount`·`average_intensityOrRawImageMatrix` 반환값). 단, `specialmode` 생략 시 기본값·비트 조합 가능 여부, `waitForImage = 4`의 실제 반환값, 원시 행렬 차원 규격과 `targetmemptr` 버퍼 포맷은 원문 미기재(`미확인`).

## 개요

`Screen('GetCapturedImage')`는 비디오 캡처 장치 `capturePtr`에서 새 이미지를 가져와 창 `windowPtr`에서 표시·재생할 수 있도록 변환하고, 원문 그대로 성공 시(`"on successfull completion"`) **텍스처** 핸들 `texturePtr`를 반환합니다.

```matlab
[ texturePtr [capturetimestamp] [droppedcount] [average_intensityOrRawImageMatrix]]=Screen('GetCapturedImage', windowPtr, capturePtr [, waitForImage=1] [,oldTexture] [,specialmode] [,targetmemptr]);
```

- **[역주]** 원문에 `"successfull"`(`successful`의 오타)이 있습니다.

## 주요 인자

### 1. `windowPtr`, `capturePtr`
- `windowPtr`: 캡처한 이미지를 시각적으로 재생·표시할 창 핸들입니다.
- `capturePtr`: 이미지를 가져올 비디오 캡처 장치 핸들입니다.

### 2. `waitForImage` (기본값 `1`)
| 값 | 동작 및 `texturePtr` 반환 |
|---|---|
| `1` (기본값) | 새 이미지가 준비될 때까지 대기(블로킹)한 뒤 **텍스처** 핸들을 반환합니다. |
| `0` | 블로킹하지 않고 폴링합니다. 준비된 이미지가 없으면 `texturePtr = 0`을, 캡처가 중지되어 더 이상 준비될 이미지가 없으면 `-1`을 반환합니다. |
| `2` | **텍스처** 없이 이미지의 합산 강도(`summed intensity`)나 타임스탬프만 얻을 때 사용합니다(블로킹). 원문 그대로 새 프레임 가용 여부와 무관하게(`"irrespective of availabilty of new frames"`) `texturePtr`는 항상 `0`이므로, `0`이 아닌 `summed_intensity` 등 다른 반환값으로 프레임 도착 여부를 확인해야 합니다. |
| `3` | `2`와 동일하지만 블로킹하지 않고 폴링만 수행합니다. `texturePtr`는 항상 `0`입니다. |
| `4` | 특수 모드로 블로킹하지 않고 정보도 반환하지 않지만 캡처 엔진이 계속 동작하도록 유지합니다. MATLAB 안에서 캡처 상태나 영상 데이터에 접근하지 않고 백그라운드 하드디스크 비디오 녹화만 수행할 때 원문 그대로 가장 리소스 소모가 적은(`"least ressource consuming"`) 방법입니다. |

- **[역주]** 원문에 `"availabilty"`(`availability`의 오타)와 `"ressource"`(`resource`의 오타)가 있습니다. 또한 본 항목에서는 4번째 반환값을 `"summed intensity"`/`"summed_intensity"`(합산 강도)로 부르지만, 문서 하단의 반환값 설명에서는 `0.0`~`1.0`으로 정규화된 평균 강도(`average_intensityOrRawImageMatrix`)로 서술되어 용어가 어긋납니다.

### 3. `oldTexture` (선택)
- 이미 존재하는 **텍스처** 핸들을 전달하면 새 **텍스처**를 생성하지 않고 기존 **텍스처**의 내용을 새 이미지로 덮어써 재활용합니다.
- 저사양 그래픽 하드웨어에서 더 높은 캡처 프레임 속도와 낮은 지연 시간을 얻는 데 도움이 될 수 있습니다.
- `oldTexture = 0`을 전달하는 것은 인자를 생략한 것과 동일합니다.

### 4. `specialmode` (선택) 및 `targetmemptr` (선택)
원문 그대로 **텍스처**에 대한 특수 처리를 요청할 수 있습니다(`"allows to request special treatment of textures"`). 원문에서 직접 확인된 값은 다음과 같습니다.

| 값 | 동작 및 유의사항 |
|---|---|
| `1` | 다른 형식 대신 `GL_TEXTURE_2D` **텍스처** 사용을 요청합니다. 일반적으로는 효율이 떨어질 수 있으나 실시간 이미지 블러링에 유용합니다. |
| `2` | 4번째 반환값 `average_intensityOrRawImageMatrix`가 합산 픽셀 강도(`summed pixel intensity`) 대신 MATLAB(예: Image Processing Toolbox)에서 바로 쓸 수 있는 `uint8` 또는 `uint16` 원시 이미지 행렬을 반환합니다. `uint8`은 `0`~`255` 범위이며, 고비트 심도 캡처용 `uint16`은 최상위 비트(16번째 비트)에 원문 그대로 카메라 센서 데이터의 최상위 비트(`"the cameras sensor data"`)가 정렬되어 16비트 미만 센서는 최하위 비트가 모두 `0`으로 채워집니다(예: 12비트 센서는 최하위 4비트가 `0`). |
| `4` | `targetmemptr`에 `double`로 인코딩된 메모리 포인터를 함께 전달하면, 원시 이미지 데이터를 4번째 반환값 행렬로 돌려주지 않고 해당 메모리 버퍼에 직접 복사합니다. 버퍼 크기가 충분하지 않으면 MATLAB 또는 Octave가 크래시합니다(**전문가 전용**). |
| `8` | 고정밀 그리기를 요구합니다. 자세한 의미는 `Screen('MakeTexture')`의 `specialFlag == 2` 설명을 참고합니다. |
| `16` | `GL_TEXTURE_2D` **텍스처**의 자동 밉맵(mipmap) 생성을 비활성화합니다. |
| `32` | 인자 없는 `Screen('Close')` 호출로 해당 **텍스처**가 닫히지 않도록 방지합니다. |

- **[역주]** 원문에 다음과 같은 표기 오류가 있습니다: (1) 목적어 없는 `"allows to request"` 구문, (2) 소유격 아포스트로피 누락 `"the cameras sensor data"`(`camera's`), (3) `Screen('MakeTexture')`의 실제 인자명 `specialFlags`를 단수 `"specialFlag"`로 기재, (4) 시그니처와 전반부는 소문자 `specialmode`인데 값 `16`·`32` 설명에서만 대문자 `M`이 들어간 `"specialMode"`로 혼용.

## 반환값 상세

- **`texturePtr`**: 획득한 이미지의 **텍스처** 핸들(상태별 `0`·`-1` 반환 규칙은 `waitForImage` 표 참조).
- **`capturetimestamp`** (선택): 반환된 이미지가 캡처된 시스템 시각.
  - **Linux + `dc1394` 캡처 엔진 + 적합한 전문가용 IIDC 1394 FireWire 카메라**에서 매우 정밀함이 검증되었습니다.
  - OS/X에서도 유사할 수 있으나 광범위하게 검증되지 않았으며, 다른 OS·캡처 엔진·카메라에서는 정밀도를 알 수 없는 대략적 근사치일 수 있습니다.
- **`droppedcount`** (선택):
  - 실시간 동기화 유지 또는 내부 버퍼 메모리 부족으로 인해 버려진 캡처 프레임 수입니다.
  - 단, 원문 그대로 `Screen('StartVideoCapture')`에서 `'dropFrames'` 플래그를 지정하지 않은 경우(`dropframes = 0` 기본 큐잉 동작)에는 아직 가져올 수 있는 대기 버퍼 수(전달 대기 중인 큐의 버퍼 개수)를 보고합니다.
  - **[역주]** `Screen('StartVideoCapture')` 공식 시그니처의 인자명은 소문자 `dropframes`이나 본 문서에서는 `'dropFrames'`로 대소문자가 다르게 표기되었습니다.
- **`average_intensityOrRawImageMatrix`** (선택):
  - 기본 동작(`specialmode = 2` 미사용 시): 이미지 모든 채널의 모든 픽셀 강도 평균값(전반적 밝기 척도)을 `0.0`~`1.0` 범위로 정규화해 반환합니다(완전 검정 `0.0`, 완전 흰색 포화 `1.0`). 추가 계산 시간이 필요하므로 꼭 필요할 때만 조회하는 것이 좋습니다.
  - `specialmode = 2` 사용 시: `uint8` 또는 `uint16` 원시 이미지 행렬을 반환합니다.

## 원문 미확인 사항

- `specialmode` 생략 시 명시적 숫자 기본값과 여러 플래그 값(`1`, `2`, `4`, `8`, `16`, `32`)의 비트 합산 조합 지원 여부: `미확인`
- `waitForImage = 4`로 호출했을 때 각 반환 인자의 실제 반환값: `미확인`
- `specialmode = 2`로 반환되는 원시 이미지 행렬의 정확한 차원 배열 순서(예: `[높이 × 너비 × 채널]` 여부) 및 `targetmemptr` 포인터 생성·버퍼 크기 계산 규격: `미확인`

## 관련 함수

- `CloseVideoCapture`, `StartVideoCapture`, `StopVideoCapture`, `GetCapturedImage`
  - **[역주]** 공식 원문 `See also` 목록에 자기 자신인 `GetCapturedImage`가 함께 기재되어 있습니다.
