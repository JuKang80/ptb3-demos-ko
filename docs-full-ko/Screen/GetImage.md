# Screen('GetImage') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-GetImage
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('GetImage') — 창·텍스처 화면을 이미지 행렬로 캡처](../../docs/Screen/GetImage.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
imageArray=Screen('GetImage', windowPtr [,rect] [,bufferName] [,floatprecision=0] [,nrchannels=3])
```

창 또는 텍스처에서 이미지를 MATLAB/Octave로 천천히 복사하며, 기본적으로 `uint8` 배열을 반환합니다.

`Screen('AsyncFlipBegin')`으로 인해 비동기 플립(asynchronous flip)이 대기 중인 온스크린 창에 대해서는 이 함수를 호출할 수 없습니다. 이러한 플립을 먼저 완료하십시오. 비동기 플립이 진행 중일 때 다른 온스크린 창, 오프스크린 창, 또는 텍스처를 읽어 들이는 것(readback)은 가능하지만, 성능에 큰 영향을 미치므로 권장하지 않습니다.

반환되는 `imageArray`는 기본적으로 3개의 레이어를 가지며, 즉 RGB 이미지입니다.

`"windowPtr"`는 이미지를 반환할 온스크린 창, 오프스크린 창, 또는 텍스처의 핸들입니다.

`"rect"`는 복사할 사각형 하위 영역이며, 기본값은 전체 창입니다. 지정한 이미지 하위 영역은 창 내부에 완전히 포함되어야 하며, 그렇지 않으면 이 함수는 오류와 함께 중단됩니다.

MATLAB/Octave는 `uint8` 배열에 대해 수학 연산을 수행하려고 하면 오류를 발생시키므로 `double`을 사용해 변환해야 할 수 있습니다. 예를 들어 `imageArray/255`는 오류를 발생시키지만 `double(imageArray)/255`는 정상 동작합니다. `Screen` `'PutImage'`와 `'CopyWindow'`도 함께 참고하십시오.

`"bufferName"`은 이미지를 복사할 버퍼를 지정하는 문자열입니다. `'bufferName'` 인자는 오프스크린 창과 텍스처에서는 의미가 없으며 별도 경고 없이 무시됩니다. 온스크린 창에서는 기본값이 `'frontBuffer'`이며, 즉 그 시점에 그래픽 카드의 비디오 출력을 통해 디스플레이 장치로 전송되고 있는 이미지를 반환합니다. OpenGL-ES 그래픽 하드웨어에서는 `'backBuffer'` 또는 `'drawBuffer'`를 제외한 모든 `'bufferName'` 설정이 무시되며, 이미지 데이터는 항상 `'drawBuffer'` 또는 `'backBuffer'`에서 읽어 옵니다. 이는 그러한 임베디드 하드웨어의 불가피한 시스템 제약입니다.

프레임 순차 스테레오(frame-sequential stereo) 모드가 활성화된 경우 `'frontLeftBuffer'`는 왼쪽 눈용으로 생성된 이미지를, `'frontRightBuffer'`는 오른쪽 눈 시점의 이미지를 반환합니다. 더블 버퍼링(double-buffering)이 활성화된 경우 `'backBuffer'`, 즉 다음 `Screen('Flip')` 명령 이후 피험자가 보게 될 이미지를 반환할 수도 있으며, 프레임 순차 스테레오에서는 `'backLeftBuffer'`와 `'backRightBuffer'`도 각각 사용할 수 있습니다. `'frontBuffer'`와 `'backBuffer'` 이미지 및 그 스테레오 변형들은 모두 시스템 프레임버퍼에 실제로 인코딩되어 그래픽 하드웨어의 비디오 출력으로 전송되는 최종 이미지를 반환합니다. 이러한 이미지는 Psychtoolbox 이미징 파이프라인(imaging pipeline)이 수행한 모든 후처리(예: Retina 디스플레이 처리, 기하 변환, 색 변환, 특정 유형의 감마 보정, 스테레오 후처리, 또는 Bits#이나 Datapixx 같은 장치용 특수 픽셀 인코딩)의 결과입니다. 따라서 온스크린 창에 직접 그린 내용과 크기 및 형식이 다를 수 있습니다.

`'aux0Buffer'` - `'aux3Buffer'`는 OpenGL AUX 버퍼 0부터 3의 내용을 반환합니다. 자신이 무엇을 하고 있는지 정확히 알고 있는 경우에만 AUX 버퍼를 조회하십시오. 그렇지 않으면 스크립트가 충돌(crash)합니다. 이 기능은 주로 PTB 내부 디버깅 용도입니다.

이미징 파이프라인이 활성화된 경우 `'drawBuffer'`를 요청하여 파이프라인 처리 전의 미처리 백버퍼(unprocessed backbuffer) 내용을 반환받을 수도 있습니다.

이미징 파이프라인이 활성화된 상태에서 `'backBuffer'`를 조회할 때는 `Screen('Flip')`, `Screen('AsyncFlipBegin')`, 또는 `Screen('DrawingFinished')`를 호출한 이후에만 최신 결과를 얻을 수 있으며, 그렇지 않으면 오래된(stale) 결과를 얻게 될 수 있습니다. PTB 자체 구현 프레임 순차 스테레오 모드를 사용하는 경우 `Screen('Flip')` 또는 `Screen('DrawingFinished')` 이후에 `'backLeftBuffer'`와 `'backRightBuffer'`를 조회하는 것은 명확히 정의되어 있지만, `'frontLeftBuffer'`, `'frontRightBuffer'`, 또는 `'frontBuffer'`를 조회하면 왼쪽·오른쪽 스테레오 이미지 배정이 사실상 우연에 좌우되어 예기치 않게 왼쪽 버퍼와 오른쪽 버퍼 이미지가 뒤바뀌어 반환될 수 있습니다.

`"floatprecision"`은 선택적 플래그로, `1`로 설정하면 이미지 데이터가 `uint8` 행렬 대신 배정밀도(`double`) 행렬로 반환됩니다. 일반 이미지 데이터는 `0`~`255` 범위 대신 정규화된 `0.0`~`1.0` 범위로 반환된다는 점에 유의하십시오. 부동소수점 리드백(floating point readback)은 부동소수점 정밀도 텍스처나 오프스크린 창을 읽거나, 이미징 파이프라인이 활성화되고 HDR 모드(즉 8bpc 초과 프레임버퍼)가 선택된 프레임버퍼를 읽어 들일 때만 유용합니다. OpenGL-ES 하드웨어에서는 부동소수점 프레임버퍼만 `'floatprecision'` 리드백을 지원합니다.

`"nrchannels"`는 반환할 색상 채널 수입니다. 기본적으로 3채널(RGB)이 반환됩니다. Red/Luminance 전용은 `1`, Red+Green 또는 Luminance+Alpha는 `2`, RGB는 `3`, RGBA는 `4`를 지정합니다. `2` 설정은 OpenGL-ES 하드웨어에서 지원되지 않습니다.

### 관련 항목 (See also)

`PutImage`, [CopyWindow](CopyWindow.md), [CreateMovie](CreateMovie.md), [FinalizeMovie](FinalizeMovie.md)
