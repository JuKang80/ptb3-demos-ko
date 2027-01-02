# PsychColorCorrection — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychColorCorrection
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychColorCorrection — 이미징 파이프라인 GPU 색·감마 보정 제어](../../docs/PsychGLImageProcessing/PsychColorCorrection.md)

---

##### > Psychtoolbox > PsychGLImageProcessing

```matlab
varargout = PsychColorCorrection(cmd, varargin)
```

이 함수는 PTB 이미징 파이프라인에 내장된 색 보정(color correction) 및 변환 메커니즘을 설정하고 제어하는 데 사용합니다. 보정된 자극 출력을 위해 여러 색 보정 메서드 중 하나를 선택하고 선택한 메서드의 매개변수를 변경할 수 있습니다. 이 기능은 이미징 파이프라인이 활성화되어 있고 특정 출력 장치와 함께 사용할 때만 동작합니다.

이 함수들은 주로 CRS Bits++의 Mono++ 또는 Color++ 모드나 비디오 감쇠기(video attenuators) 같은 특수 고정밀 / HDR 출력 장치와 PTB를 함께 사용할 때 빠른 색 보정(예: 감마 보정)을 제공하기 위해 만들어졌습니다. 이러한 장치를 구동할 때는 그래픽 카드의 표준 감마 보정 메커니즘을 사용할 수 없으므로 PTB가 직접 보정을 수행해야 합니다.

표준 8bpc 프레임버퍼에서는 단순한 감마 보정이나 색 보정을 위해 이 함수가 필요하지 않습니다. 대신 `Screen('LoadNormalizedGammaTable')` 명령을 사용해 그래픽 카드에 내장된 감마 테이블로 감마 보정을 수행합니다. Bits++ 모드에서 Bits++ 박스를 사용하는 경우에도 마찬가지로 `Screen('LoadNormalizedGammaTable')`로 제어되는 Bits++ 장치의 내장 테이블을 사용합니다.

룩업 테이블 변환보다 더 복잡한 보정 방식이 필요하다면 이미징 파이프라인이 활성화되어 있는 한 일반 8비트 프레임버퍼에서도 이 함수를 사용할 수 있습니다. 다만 단순한 경우에는 표준 프레임버퍼에 이 함수를 사용할 필요가 없으며, 단순한 경우에는 그래픽 카드의 감마 테이블이 더 효율적이라는 점을 알아 두는 것이 중요합니다.

### 사용 방법 (How to use)

1. 온스크린 창을 열기 전에 다음 `PsychImaging()` 설정 호출을 사용해 적용할 디스플레이 색 보정 메서드와 적용 대상 뷰 채널(많은 스테레오 디스플레이 구성처럼 채널이 여러 개인 경우)을 지정합니다:

```matlab
PsychImaging('AddTask', whichChannel, 'DisplayColorCorrection', methodname);
```

- 여기서 `whichChannel`은 스테레오 구성의 좌안 또는 우안 디스플레이 출력 채널/장치를 뜻하는 `'LeftView'` 또는 `'RightView'`, 혹은 단일 디스플레이 모노스코픽 구성이거나 스테레오 구성의 양쪽 채널 모두에 동일한 색 보정을 적용하려는 경우 `'FinalFormatting'`을 지정할 수 있습니다. `methodname` 매개변수는 지원되는 메서드 중 하나의 이름을 담은 문자열입니다(지원 메서드 목록은 아래 개요 참고).

주의(CAUTION): 지정 순서가 중요합니다. 여러 색 보정 메서드나 다른 이미지 처리 연산을 동시에 사용하는 경우 실행되어야 하는 순서대로 지정해야 합니다. 시스템이 합리적인 순서로 연산을 정렬하려 시도하지만 완벽하지는 않습니다.

2. 그런 다음 `PsychImaging()` 하위 명령으로 다른 모든 창 매개변수를 지정한 뒤, 이미징 파이프라인을 사용할 때와 마찬가지로 일반적인 `win = PsychImaging('OpenWindow', ....);` 호출로 온스크린 창을 엽니다. 이렇게 하면 창이 열리고 해당 메서드에 적합한 기본 매개변수로 선택한 색 보정 메서드가 적용됩니다.

3. 스크립트 실행 중 언제든지 아래에 설명된 `PsychColorCorrection()` 하위 함수를 통해 선택한 색 보정 메서드의 동작 매개변수를 변경할 수 있습니다. 매개변수를 변경할 온스크린 창의 창 핸들을 지정해야 하며, 각 디스플레이 채널별로 별도의 색 보정 매개변수를 사용하는 스테레오 디스플레이 구성에서는 변경할 디스플레이 채널 이름 `whichChannel`(예: `'LeftView'`)도 함께 지정해야 합니다. 변경 사항은 다음 `Screen('Flip')` 시점부터 적용됩니다.

## 지원되는 디스플레이 색 보정 메서드 (Supported display color correction methods)

다음은 `PsychImaging('DisplayColorCorrection', ....., methodname)`의 `methodname` 매개변수로 전달할 수 있는 메서드 이름입니다.

### `methodname`은 지원되는 메서드 중 하나의 이름 문자열입니다

- `'None'`: 아무 작업도 수행하지 않습니다. 가장 빠르지만 가장 안전하지는 않습니다.

  자극에 (실수로) 표시 가능한 범위를 벗어나는 색상이나 휘도 값이 포함된 경우 해당 픽셀은 정의되지 않은 출력 색상을 표시할 수 있으며, 이는 대개 원하는 결과가 아닙니다. 이 모드는 `'ClampOnly'`보다 약 10% 빠릅니다. Bits++를 Mono++ 또는 Color++ 모드로 사용하는 경우(이때는 `'ClampOnly'`가 기본값)를 제외하고, 메서드를 선택하지 않으면 이 모드가 기본값입니다.

- `'ClampOnly'`: 어떠한 색 변환도 적용하지 않습니다. Mono++ 또는 Color++ 모드의 Bits++에서 기본값입니다.

  이 모드에서는 값이 항상 `PsychColorCorrection('SetColorClampingRange')`로 요청한 범위 안에 유지되도록 `'SetColorClampingRange'`(아래 참고)로 설정한 한계값에 맞춰 클램핑(clamping)할 뿐 다른 작업은 하지 않습니다.

- `'CheckOnly'`: 어떠한 색 변환도 적용하지 않습니다.

  이 모드에서는 값이 `PsychColorCorrection('SetColorClampingRange')`로 설정한 한계값 내에 있는지 검사합니다. 범위를 벗어난 값은 육안 검사로 문제 영역을 확인할 수 있도록 시각적으로 표시됩니다. 즉, 자극에서 명확히 감지할 수 있는 아티팩트가 생기도록 모든 값을 먼저 클램핑한 뒤 반전(inverted)합니다. 더 나은 시각적 마커를 찾으면 향후 이 "마커" 방식이 변경될 수 있습니다. 이 모드는 피험자 실험 실행용이 아니라 자극 스크립트 디버깅용입니다.

### `'SimpleGamma'` : 멱법칙(power-law) 기반 감마 보정 적용

단순 감마 보정은 입력 값에 멱법칙 `outcolor = incolor ^ EncodingGamma`를 적용합니다. `incolor`는 보정되지 않은 입력 색상 또는 강도, `outcolor`는 보정된 출력 값, `EncodingGamma`는 적용할 인코딩 감마 값입니다. 감마 값을 설정하는 방법은 `PsychColorCorrection('SetEncodingGamma')`를 참고합니다. 감마 보정 후 출력 값은 `PsychColorCorrection('SetColorClampingRange')`로 설정한 범위로 클램핑됩니다.

보다 복잡한 감마 보정 함수를 사용하기 위해 추가 매개변수를 제공하는 방법은 `PsychColorCorrection('SetExtendedGammaParameters')`를 참고합니다.

### `'MatrixMultiply4'` : 4×4 색 변환 행렬 곱셈

색상의 RGB 성분에 네 번째 "상수 1" 성분을 추가해 확장하고, 지정한 4×4 행렬을 곱한 뒤 결과를 네 번째 성분으로 나누어 정규화하여 변환된 rgb 성분을 출력 색상으로 반환합니다. 알파 채널은 수정 없이 그대로 통과합니다.

```matlab
rgbw' = M * [r,g,b,1]'
out.rgb = [r', g', b'] / w'
out.a = a
```

- `'SensorToPrimary'` : `SensorToPrimary.m`과 동일한 변환을 구현합니다.

  XYZ 센서 삼자극치(tristimulus values)를 표준 RGB 원색(primary color) 값으로 변환할 수 있습니다. 적절한 감마 보정 메서드를 통해 디스플레이 장치가 선형화되어 있는 경우에 올바른 방법입니다.

  XYZ 색 값을 RGB 원색으로 실제 변환할 때 사용할 캘리브레이션 구조체 `cal`을 지정하려면 아래의 `PsychColorCorrection('SetSensorToPrimary')` 함수를 사용합니다.

- `'xyYToXYZ'` : `xyYToXYZ.m`과 동일한 변환을 구현합니다.

  색도 `(x, y)` 및 휘도 `(Y)` 색 좌표 `xyY`를 삼자극치 `XYZ` 색 좌표로 변환할 수 있습니다. M-함수 `XYZ = xyYToXYZ(xyY)`와 동일한 색 공간 변환을 수행합니다.

- `'LookupTable'` : 색상 테이블 룩업(CLUT)을 통한 색 보정을 적용합니다.

  선택 가능한 해상도(슬롯 수)와 범위의 색상 룩업 테이블을 전달할 수 있으며, 이후 주어진 프레임버퍼 입력 값에 대응하는 보정된 색 값을 조회하는 데 사용됩니다.

- `'LookupTable3D'` : 3D 색상 테이블 룩업을 통한 색 보정을 적용합니다.

  선택 가능한 해상도(차원당 슬롯 수)와 범위의 3D 색상 룩업 테이블을 전달할 수 있으며, 이후 주어진 프레임버퍼 입력 값에 대응하는 보정된 색 값을 조회하는 데 사용됩니다.

- `'GainMatrix'` : 2D 게인 행렬(gain matrix) 룩업을 통한 색 게인 보정을 적용합니다.

  디스플레이의 각 개별 출력 픽셀에 대한 휘도 또는 색 게인 보정 계수를 저장하는 2D 행렬 `G`를 적용할 수 있습니다. 각 2D 디스플레이 픽셀 위치 `(x, y)`마다 자극 이미지 `I(x, y)`에 게인 행렬의 대응 게인 계수 `G(x, y)`를 곱하고 그 결과 `O(x, y)`를 이후 처리 및 표시에 사용합니다. `G(x, y)`는 휘도 보정을 위한 단일 스칼라이거나, `G`가 3층(3-layer) 행렬인 경우 각 색 채널과 픽셀 위치별로 개별 게인을 갖는 RGB 벡터일 수 있습니다.

  ```matlab
  O(x,y) = I(x,y) * G(x,y).
  ```

  이 메서드를 감마 보정 등 다른 보정 메서드와 함께 사용하려면 올바른 결과를 위해 비선형 감마 보정이 이 메서드의 출력에 적용되어야 하므로 이 명령을 먼저 지정해야 합니다.

  온스크린 창 `window`를 연 뒤에는 다음 호출을 통해 2D 게인 `matrix`를 정의해야 합니다:

  ```matlab
  PsychColorCorrection('SetGainMatrix', ...);
  ```

  자세한 내용은 아래의 `'SetGainMatrix'` 설명을 참고합니다.

- `'AnaglyphStereo'` : 애너글리프 스테레오(anaglyph stereo) 알고리즘을 적용합니다.

  `SetAnaglyphStereoParameters('ColorAnaglyphMode')` 또는 그 관련 함수를 사용할 때 `stereoMode` 6~9에서 쓰이는 것과 유사한 애너글리프 셰이더를 로드합니다. 이는 단일 디스플레이나 프로젝터로 출력하기 위해 하나의 프레임버퍼에 전체 애너글리프 이미지를 렌더링하는 대신, "좌안" 애너글리프 이미지와 "우안" 애너글리프 이미지를 서로 다른 디스플레이나 프로젝터로 보내 애너글리프 스테레오 제시를 수행하고자 할 때 유용합니다. 예를 들어 그래픽 카드의 두 비디오 출력에 두 대의 비디오 프로젝터를 연결해 한 프로젝터는 좌안 이미지를, 다른 한 프로젝터는 우안 이미지를 투사하는 경우입니다. 이 경우 데스크톱 확장 스테레오 출력을 위해 `stereoMode` 4 또는 5(일반적으로 Linux 또는 Windows)를 선택하거나, 듀얼 창 스테레오 출력을 위해 10(OSX)을 선택합니다. 그런 다음 각 뷰 채널의 끝에 애너글리프 셰이더를 추가하기 위해 다음을 사용합니다:

  ```matlab
  PsychImaging('AddTask', 'LeftView', 'DisplayColorCorrection', 'AnaglyphStereo')
  PsychImaging('AddTask', 'RightView', 'DisplayColorCorrection', 'AnaglyphStereo')
  ```

  각 이미지 처리 채널에 개별 셰이더를 추가하고 온스크린 창을 연 뒤에는, `stereoMode` 6~9의 일반 애너글리프 스테레오 설정으로 만든 것처럼 `SetAnaglyphStereoParameters()`를 사용해 애너글리프 스테레오 제시의 매개변수를 설정할 수 있습니다.

## 지원되는 런타임 하위 함수 (Supported runtime Subfunctions)

```matlab
oldlevel = PsychColorCorrection('Verbosity' [, newlevel]);
```

현재 상세 출력 수준(verbosity)을 선택적 반환값 `oldlevel`로 반환하고, 선택적으로 `newlevel`을 통해 새 상세 출력 수준을 설정합니다. 상세 출력 수준은 일부 루틴에서 상태 출력을 얼마나 출력할지에 영향을 줍니다: `0` = 출력 없음, `1` = 오류만, `2` = 오류 및 경고, `3` = 오류 + 경고 + 일부 정보.

아래의 루틴들은 색 보정이 활성화된 창을 연 **이후에** 호출해야 합니다. 언제든지 호출할 수 있으며 변경된 설정은 다음 `Screen('Flip')` 시점에 적용됩니다. `window`가 스테레오 디스플레이 창인 경우, PTB에 두 스테레오 뷰 채널 중 어느 채널의 설정을 변경할지 알려주기 위해 선택적 `viewId` 매개변수를 지정하고 싶거나 지정해야 할 수 있습니다. 양쪽 스테레오 뷰가 동일한 물리적 디스플레이 장치에 표시된다면 이 매개변수는 필요하지 않습니다. 각 뷰가 서로 다른 물리적 디스플레이로 출력되는 경우에는 각각 별도로 캘리브레이션해야 할 수 있습니다. `viewId`에 허용되는 값은 `'AllViews'`, `'LeftView'`, `'RightView'`이며, `PsychImaging()`으로 창을 설정할 때 사용한 `whichChannel` 설정에 대응합니다.

```matlab
PsychColorCorrection('SetColorClampingRange', window, min, max [,viewId]);
```

- 온스크린 창 `window`에 허용되는 출력 색상 또는 휘도 강도 값의 범위를 구간 `[min; max]`로 설정합니다. 이 범위를 벗어나는 값은 최솟값 `min` 또는 최댓값 `max`로 클램핑되거나, `'CheckOnly'` 모드에서는 범위 초과로 시각적 표시가 됩니다. 기본 범위는 `[0.0 ; 1.0]`이며, 이는 디스플레이 장치가 실제로 표시할 수 있는 범위입니다.

```matlab
PsychColorCorrection('SetEncodingGamma', window, gamma [,viewId]);
```

- 창 `window`의 감마 보정에 사용할 감마 값을 설정합니다. `gamma`는 모든 색 채널(또는 단일 휘도 채널)에 동일한 감마를 적용할 경우 단일 스칼라로, 각 색 채널을 개별 감마 값으로 보정할 경우 3요소 벡터 `[gammaRed, gammaGreen, gammaBlue]`로 지정할 수 있습니다.

  값이 적용되는 방식은 선택한 색 보정 메서드(위 참고)에 따라 달라집니다. 가장 단순한 메서드(`'SimpleGamma'`)는 입력 값에서 출력 값으로 단순 멱법칙 매핑 `out = in ^ gamma`를 수행합니다. `in`은 0보다 커야 하고 `gamma`도 0보다 커야 하며, 그렇지 않으면 그래픽 하드웨어에 따라 결과가 정의되지 않을 수 있습니다. 다만 일반적으로는 약 `0.33`~`1.0` 범위의 인코딩 `gamma` 값만 의미가 있습니다.

  예시: 모니터의 "디코딩 감마(decoding gamma)"가 1.8이라면 `gamma`의 올바른 설정은 `gamma = 1/1.8`입니다. 디코딩 감마가 2.2라면 `gamma = 1/2.2`를 선택합니다.

```matlab
PsychColorCorrection('SetExtendedGammaParameters', window, minL, maxL, gain, bias [,viewId]);
```

- 창 `window`의 감마 보정을 미세 조정하기 위한 추가(선택적) 매개변수를 설정합니다. 이 모든 매개변수에는 합리적인 기본값이 있습니다. 모든 색 채널(또는 단일 휘도 채널)에 같은 설정을 적용하려면 스칼라 값으로, 각 색 채널마다 다른 값을 적용하려면 채널별 성분 하나씩을 담은 3요소 벡터로 지정할 수 있습니다.

  이 함수를 최소 한 번 호출한 이후에는 입력 값을 출력 값으로 매핑할 때 다음 공식이 사용됩니다(`gamma`는 `'SetEncodingGamma'` 함수로 설정한 값, `in`은 입력 값, `out`은 출력 값):

  ```matlab
  out = bias + gain * ( ((in-minL) / (maxL-minL)) ^ gamma )
  ```

  필수 매개변수:
  - `minL`: 예상되는 최소 입력 휘도/강도 값 (기본값 `0.0`)
  - `maxL`: 예상되는 최대 입력 휘도/강도 값 (기본값 `1.0`)
  - `gain`: 멱법칙 매핑 후 적용할 게인 계수 (기본값 `1.0`)
  - `bias`: 출력 전 최종 결과에 더할 바이어스/오프셋 (기본값 `0.0`)

```matlab
PsychColorCorrection('SetMultMatrix4', window, matrix [, viewId]);
```

- `'MatrixMultiply4'` 색 보정 메서드에 사용할 4×4 색 변환 행렬을 설정합니다. `matrix`는 사용할 2D 4행×4열 행렬이어야 합니다. 기본적으로 행렬은 단위 행렬(identity matrix)로 설정됩니다.

```matlab
PsychColorCorrection('SetSensorToPrimary', window, cal [, viewId]);
```

- `'SensorToPrimary'` 색 보정 메서드에 사용할 캘리브레이션 구조체 `cal`을 설정합니다. `cal`은 M-함수 `SensorToPrimary()`에 사용하는 것과 동일한 입력 형식이어야 합니다. 기본적으로 변환은 "무연산(no operation)" 상태입니다.

```matlab
PsychColorCorrection('SetLookupTable', window, clut [, viewId][, maxinput=1][, scalefactor]);
```

- `'LookupTable'` 색 보정 메서드에 사용할 색상 룩업 테이블 `clut`을 지정합니다. `clut`은 순수 휘도 룩업 테이블의 경우 1열 벡터여야 하며, RGB 색상 룩업 테이블의 경우 색 채널당 1열씩(`[1, 2, 3] = [Red, Green, Blue]`) 갖는 3열 행렬이어야 합니다. `clut`은 최소 1행 이상이어야 하지만 대개 2행보다 훨씬 많은 행을 가지며, 주어진 출력 장치 비트 심도 `bpc`에 대해 일반적으로 `n = 2^bpc`에 가까운 행 수를 가집니다. 10비트 출력 장치라면 완벽한 1:1 매핑을 위해 보통 `n = 2^10 = 1024`행을 사용합니다. 런타임에 색 보정은 다음 공식으로 수행됩니다: 입력 빨강·초록·파랑 색 성분을 `Rin`, `Gin`, `Bin`이라 하고 프레임버퍼의 최종 출력 값을 `Rout`, `Gout`, `Bout`이라 합니다. 먼저 `Rin`, `Gin`, `Bin`을 각각 `0.0`~`maxinput`(기본값 `maxinput = 1.0`) 범위로 클램핑합니다. `scalefactor`는 기본적으로 `scalefactor = [clut의 행 수 - 1] / maxinput`으로 선택되어, 가능한 입력 범위 `0`~`maxinput`을 `clut`에 저장된 전체 항목 범위를 포괄하는 행 인덱스 `1`~`rowcount` 전체에 매핑합니다. 이것이 가장 합리적인 기본값이지만 선택적 `scalefactor` 및 `maxinput` 인자로 변경할 수 있습니다.

  그런 다음 전달된 `clut`의 해당 슬롯(행 인덱스)에서 각 성분의 출력 색상을 조회합니다:

  ```matlab
  Rout = clut(Rin * scalefactor,1);
  Gout = clut(Gin * scalefactor,2);
  Bout = clut(Bin * scalefactor,3);
  ```

  `clut`의 기준 값들 사이에 있는 소수(fractional) 인덱스에 대한 색 값은 가장 가까운 두 기준 값 사이에서 선형 보간(linear interpolation)됩니다.

  마지막으로 `Rout`, `Gout`, `Bout`은 `PsychColorCorrection('SetColorClampingRange', ...)` 함수로 설정한 유효 출력 범위(기본값 `0.0`~`1.0`)로 클램핑됩니다.

```matlab
PsychColorCorrection('SetLookupTable3D', window, clut [, viewId][, maxinput=1][, scalefactor][, precision=0][, interpolate=1]);
```

- `'LookupTable3D'` 색 보정 메서드에 사용할 4D 색상 룩업 테이블 `clut`을 지정합니다. `clut`은 4D `3 × m × n × p` 행렬이어야 합니다. 첫 번째 차원은 사용할 출력 색 값을 인코딩합니다:
  - `clut(1,r,g,b) ==` 입력 색상 `[r, g, b]`에 대한 보정된 빨강 색 값
  - `clut(2,r,g,b) ==` 입력 색상 `[r, g, b]`에 대한 보정된 초록 색 값
  - `clut(3,r,g,b) ==` 입력 색상 `[r, g, b]`에 대한 보정된 파랑 색 값

  `clut`은 각 색 인덱스 차원에 최소 하나 이상의 요소(`m, n, p >= 1`)를 가져야 하지만, 의미 있는 룩업 색 보정을 위해서는 일반적으로 각 차원에 더 많은 요소가 필요합니다. 이론적으로는 출력 장치 비트 심도 `bpc`에 대해 `m, n, p == 2^bpc`가 필요하므로, 예를 들어 8비트 출력 장치에서 완벽한 1:1 매핑을 하려면 `m, n, p`가 `2^8 = 256`개 요소여야 합니다. 그러나 실제로는 이렇게 크고 조밀한 3D CLUT이 엄청난 그래픽 메모리를 차지하고 모든 그리기 연산의 속도를 크게 저하시키므로 그처럼 큰 크기를 사용하지 않는 편이 좋습니다. 좋은 성능과 구형 그래픽 카드에서의 코드 이식성을 위해 가능한 한 작고 적당한 크기를 선택합니다.

  런타임에 색 보정은 다음 3D 테이블 룩업 절차로 수행됩니다: 입력 빨강·초록·파랑 색 성분을 `Rin`, `Gin`, `Bin`이라 하고 프레임버퍼의 최종 출력 값을 `Rout`, `Gout`, `Bout`이라 합니다. 먼저 `Rin`, `Gin`, `Bin`을 각각 `0.0`~`maxinput`(기본값 `maxinput = 1.0`) 범위로 클램핑합니다. `scalefactor`는 기본적으로 `scalefactor = (1.0 / maxinput)`으로 선택되어 가능한 입력 범위 `0`~`maxinput`을 `clut`에 저장된 전체 항목 범위를 포괄하는 `0.0`~`1.0` 범위로 매핑합니다. 이것이 가장 합리적인 기본값이지만 선택적 `scalefactor` 및 `maxinput` 인자로 변경할 수 있습니다.

  그런 다음 전달된 `clut`의 해당 3D 슬롯에서 각 성분의 출력 색상을 조회합니다:

  ```matlab
  Rout = clut(1, Rin * scalefactor, Gin * scalefactor, Bin * scalefactor);
  Gout = clut(2, Rin * scalefactor, Gin * scalefactor, Bin * scalefactor);
  Bout = clut(3, Rin * scalefactor, Gin * scalefactor, Bin * scalefactor);
  ```

  색 값 `(Rin, Gin, Bin) == (0, 0, 0)`은 `clut` 차원의 첫 번째 요소 `clut(:, 1, 1, 1)`에 매핑됩니다. 최댓값 `(maxinput, maxinput, maxinput)`은 기본 `scalefactor`로 스케일링된 후 정규화된 3D 색 좌표 공간의 좌표 `(1.0, 1.0, 1.0)`에 매핑되어, `3 × m × n × p` 크기의 `clut`에서 각 차원의 최대 요소 인덱스 `clut(:, m, n, p)`에서 조회됩니다. 중간 값들은 그에 따라 적절한 `clut` 요소 인덱스로 매핑됩니다.

  기본적으로 `clut`의 기준 값들 사이에 있는 소수 인덱스의 색 값은 3차원 공간에서 가장 가까운 8개의 기준 값 사이에서 선형 보간됩니다(CLUT의 3개 색 차원 전체에 걸친 삼선형 보간, trilinear interpolation). 선택적 매개변수 `interpolate`를 `0`으로 설정하면 대신 단순 최근접 이웃 샘플링(nearest neighbour sampling)이 수행됩니다.

  선택적 `precision` 플래그는 CLUT 항목을 저장하고 처리할 정밀도를 제어합니다. 기본값인 `precision = 0`은 `Rout`, `Gout`, `Bout`의 256개 강도 수준에 대해 8비트 정밀도로 값을 저장합니다. `1`로 설정하면 최대 10비트(1,024단계) 선형 정밀도를 표현할 수 있는 16bpc 부동소수점 정밀도로 저장합니다. `2`로 설정하면 최대 23비트 선형 정밀도의 32bpc 부동소수점 정밀도로 저장합니다. `precision > 0`으로 설정하면 메모리 사용량이 2배 또는 4배로 증가하며, 크기가 작지 않은 룩업 테이블에서는 이 증가가 상당할 수 있으므로 주의합니다.

  최종 조회된 `Rout`, `Gout`, `Bout`은 `PsychColorCorrection('SetColorClampingRange', ...)` 함수로 설정한 유효 출력 범위(기본값 `0.0`~`1.0`)로 클램핑됩니다.

  본질적으로 이 색 보정 방식은 RGB 입력 삼중쌍에서 RGB 출력 삼중쌍으로의 임의 매핑을 정의할 수 있어 매우 높은 유연성을 제공합니다. 다만 입력 색상에서 출력 색상으로의 불연속성이 매우 큰 매핑은 그래픽 카드의 그리기 성능에 상당한 악영향을 미칠 수 있으므로 CLUT을 현명하게 정의해야 합니다.

```matlab
PsychColorCorrection('SetGainMatrix', window, matrix [, viewId][, precision=2]);
```

- `'GainMatrix'` 메서드의 게인 행렬을 설정합니다. `matrix`가 2D 행렬이면 게인이 모든 색 채널에 동일하게 적용됩니다. `matrix`가 3D 행렬이면 `matrix(y, x, 1)`이 빨강 채널 게인, `matrix(y, x, 2)`가 초록 채널 게인, `matrix(y, x, 3)`이 파랑 채널 게인을 정의합니다.

  선택적 `precision` 매개변수는 게인 계수를 저장할 수치 정밀도를 정의합니다. 기본값인 `2`는 32비트 부동소수점 정밀도(소수점 이하 약 6자리)로 저장합니다. `1`은 16비트 부동소수점 정밀도(약 3자리), `0`은 256단계(약 2자리)로 저장합니다. 낮은 정밀도는 정확도가 떨어지지만 필요할 때 더 빠른 처리와 더 높은 화면 갱신 속도를 가능하게 합니다.

## 내부 명령 — 일반적으로 일반 사용자가 직접 호출할 용도가 아닙니다 (Internal commands, usually not meant for direct use by pure mortals)

아래의 모든 메서드는 보통 `PsychImaging()` 내부에서 복잡한 설정 작업을 처리하기 위해 호출됩니다.

### 창을 열기 전에 호출 (Call this *before* opening a window)

```matlab
PsychColorCorrection('ChooseColorCorrection', methodname);
```

- 다음에 열릴 온스크린 창에 사용할 색 보정 메서드를 지정합니다. 창을 열기 전에 호출해야 하지만, 창을 열 때 `PsychImaging()`이나 `BitsPlusPlus()` 같은 루틴을 사용하면 대개 적절한 시점에 자동으로 호출됩니다.

### 셰이더 및 파이프라인 설정 중 `Screen('OpenWindow')` 이후에 호출 (Called after Screen('OpenWindow') during shader and pipeline setup)

```matlab
[shader, idstring, configString, overrideMain] = PsychColorCorrection('GetCompiledShaders', window, debuglevel);
```

- 선택한 색 보정 메서드에 대응하는 셰이더를 컴파일하고, 셰이더 핸들과 `idstring`을 호출 루틴으로 반환합니다. 호출 루틴은 반환된 셰이더를 다른 셰이더 코드와 링크하여 색 변환 및 출력 포맷팅을 위한 최종 GLSL 프로그램 객체를 생성합니다. `shader`는 GLSL 셰이더 핸들, `idstring`은 셰이더의 이름 문자열, `configString`은 추가 LUT 텍스처 바인딩 등을 위한 `'Hookfunction'` 호출용 셰이더 옵션 문자열입니다.

최종 처리 GLSL 프로그램 객체와 슬롯을 링크하여 이미징 파이프라인의 훅 체인(hook chain)에 연결한 이후에 호출됩니다:

```matlab
PsychColorCorrection('ApplyPostGLSLLinkSetup', window, viewId);
```

- 최종 GLSL 프로그램 객체가 생성되어 이미징 파이프라인에 연결된 이후 필요한 모든 설정 작업을 수행합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGLImageProcessing/PsychColorCorrection.m`
