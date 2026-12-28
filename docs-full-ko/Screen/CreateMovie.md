# Screen('CreateMovie') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-CreateMovie
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('CreateMovie') — 새 동영상 파일 생성](../../docs/Screen/CreateMovie.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
moviePtr = Screen('CreateMovie', windowPtr, movieFile [, width][, height][, frameRate=30][, movieOptions][, numChannels=4][, bitdepth=8]);
```

파일명 `'movieFile'`과 지정한 `'movieOptions'`에 따라 새 동영상 파일을 생성합니다.

이 함수는 해당 파일을 가리키는 핸들 `'moviePtr'`을 반환합니다.

현재는 단일 트랙 비디오 인코딩만 지원됩니다.

동영상에 오디오 트랙을 추가하는 방법은 `Screen AddAudioBufferToMovie?`를 참고하십시오.

동영상 생성은 3단계 절차로 이루어집니다.

1. `'CreateMovie'`를 통해 동영상을 생성하고 인코딩 옵션을 정의합니다.
2. `'AddFrameToMovie'` 등의 호출을 통해 동영상에 비디오 및 오디오 데이터를 추가합니다.
3. `'FinalizeMovie'`를 호출하여 동영상을 마무리하고 닫습니다.

이하의 매개변수는 모두 선택 사항이며 합리적인 기본값을 가집니다.

`'width'`: 동영상 비디오 프레임의 너비(픽셀 단위)입니다. 기본값은 창 `'windowPtr'`의 너비입니다.

`'height'`: 동영상 비디오 프레임의 높이(픽셀 단위)입니다. 기본값은 창 `'windowPtr'`의 높이입니다.

`'frameRate'`: 동영상의 재생 프레임률입니다. 기본값은 `30` fps입니다. 엄밀히 말하면 이는 재생 프레임률 그 자체가 아니라, 단일 동영상 프레임의 표시 지속 시간을 지정할 수 있는 `1/frameRate`초 단위의 정밀도(granularity)입니다. `'AddFrameToMovie'`를 호출할 때 기본값이 `1`인 선택적 매개변수 `'frameDuration'`이 있습니다. 이 매개변수는 해당 프레임의 표시 지속 시간을 `'frameDuration' / 'frameRate'`초의 분수로 정의하므로, `'frameRate'`는 이 분수의 분모를 결정합니다. 다만 `'frameDuration'`의 기본값인 `1`을 사용하고 모든 설정을 기본값으로 두는 경우에는 동영상의 `'frameRate'`와 동일하게 동작합니다.

`'movieoptions'`: `keyword=parm` 쌍으로 추가 매개변수를 정의할 수 있는 텍스트 문자열입니다. GStreamer 동영상 기록에서는 GStreamer 비디오 녹화와 동일한 옵션을 제공할 수 있습니다. 지원되는 옵션과 팁은 `help VideoRecording`을 참고하십시오.

특정 구현이나 코덱에서 알 수 없는 키워드는 조용히 무시됩니다.

`EncodingQuality=x`: 인코딩 품질을 값 `x`로 설정합니다. 범위는 최저 동영상 품질 `0.0`부터 최고 품질 `1.0`까지입니다. 기본값은 `0.5`(보통 품질)입니다. `1.0`은 종종 무손실에 가까운(near-lossless) 인코딩을 제공합니다.

`'numChannels'`: 인코딩할 이미지 채널 수(선택 사항)입니다. OpenGL 그래픽 하드웨어에서는 `1`, `3` 또는 `4`를 지정할 수 있으며, OpenGL-ES 하드웨어에서는 `3` 또는 `4`를 지정할 수 있습니다. `1` = Red/Grayscale 단일 채널, `3` = RGB, `4` = RGBA입니다. 모든 비디오 코덱이 순수 1채널 데이터나 알파 채널이 포함된 RGBA 데이터를 인코딩할 수 있는 것은 아니라는 점에 유의하십시오. 적합하지 않은 코덱을 선택하면 동영상 기록이 실패하거나, 지원되지 않는 채널(예: 알파 채널)이 조용히 버려질 수 있습니다. 또한 1채널 저장을 지원하지 않는 코덱은 Red/Grayscale 데이터를 RGB 3채널 모두에 복제할 수도 있으며, 이 경우 데이터 손실은 없지만 동영상 파일 크기가 커집니다. 기본값은 시스템에서 RGBA 4채널 데이터를 요청하여 코덱에 따라 RGBA 또는 RGB로 인코딩하는 것입니다.

`'bitdepth'`: 각 채널의 색상/강도 해상도(선택 사항)입니다. 기본값은 채널당 8비트 저장을 의미하는 `8` bpc입니다. OpenGL-ES가 아닌 일반 OpenGL 그래픽 하드웨어는 `16` bpc 이미지 리드백(readback)도 지원합니다. 그러나 모든 코덱이 `8` bpc를 초과하는 색상/휘도 정밀도로 인코딩할 수 있는 것은 아니므로, `16` bpc로 인코딩하면 실패하거나 정밀도가 더 낮은 비트(경우에 따라 `8` bpc 이하)로 조용히 축소될 수 있습니다. `'movieoptions'`에 특수 키워드 `UsePTB16BPC`를 지정하면 PTB는 1채널 또는 3채널 모드에 대해 자체 독자 16 bpc 포맷을 사용합니다. 이 포맷은 다른 소프트웨어에서는 읽을 수 없고 PTB 자체의 동영상 재생 함수로만 읽을 수 있습니다.

일반적으로 임베디드 OpenGL-ES 그래픽 하드웨어는 반환할 수 있는 이미지 데이터 유형에 더 많은 제약이 있습니다. 대부분의 비디오 코덱은 손실 압축 코덱입니다. 이러한 코덱은 동영상 파일 크기나 네트워크 대역폭을 줄이기 위해 인코딩된 비디오의 색상 또는 공간 정밀도를 의도적으로 버리며, 이는 육안으로는 쉽게 인지되지 않는 방식으로 이루어지는 경우가 많습니다. 높은 충실도(fidelity)가 필요하다면, 예를 들어 동영상을 인코딩한 뒤 다시 디코딩하여 원본 데이터와 디코딩된 데이터를 비교하는 방식으로 선택한 코덱과 매개변수 조합의 결과를 반드시 이중 확인하십시오.

### 관련 항목 (See also)

`FinalizeMovie`, [AddFrameToMovie](AddFrameToMovie.md), [CloseMovie](CloseMovie.md), `PlayMovie`, `GetMovieImage`, `GetMovieTimeIndex`, `SetMovieTimeIndex`
