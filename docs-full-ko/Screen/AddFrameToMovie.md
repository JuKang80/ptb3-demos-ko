# Screen('AddFrameToMovie') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-AddFrameToMovie
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('AddFrameToMovie') — 창·텍스처 화면을 동영상 프레임으로 추가](../../docs/Screen/AddFrameToMovie.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('AddFrameToMovie', windowPtr [,rect] [,bufferName] [,moviePtr=0] [,frameduration=1])
```

창 또는 텍스처에서 이미지를 가져와 동영상의 새 비디오 프레임으로 추가합니다.

`Screen('AsyncFlipBegin')`으로 인해 온스크린 창에 비동기 Flip이 대기 중인 상태에서는 해당 온스크린 창에 대해 이 함수를 호출할 수 없습니다. 이러한 Flip을 먼저 완료하십시오. 비동기 Flip 도중 다른 온스크린 창, 오프스크린 창 또는 텍스처를 다시 읽어 오는 것(readback)은 가능하지만, 성능에 상당한 영향을 미치므로 권장하지 않습니다.

`"windowPtr"`는 이미지를 추가할 온스크린 창, 오프스크린 창 또는 텍스처의 핸들입니다.

`"rect"`는 가져올 직사각형 부분 영역이며, 기본값은 전체 창입니다. 이 함수는 `'rect'` 인자의 왼쪽 위 모서리 좌표만 반영하며, 오른쪽 아래 모서리와 그로 인해 `'rect'`에 정의되는 너비 및 높이는 무시합니다. 추가되는 비디오 프레임의 크기는 `Screen('CreateMovie')` 호출로 동영상을 생성할 때 지정한 동영상 프레임의 고정 크기로 완전히 결정됩니다. 지정한 이미지 영역은 반드시 창 내부에 완전히 포함되어야 합니다.

`"bufferName"`은 이미지를 복사해 올 버퍼를 지정하는 문자열입니다. `'bufferName'` 인자는 오프스크린 창과 텍스처에서는 의미가 없으며 별도 경고 없이 무시됩니다. 온스크린 창에서의 기본값은 `'frontBuffer'`이며, 즉 그 시점에 그래픽 카드의 비디오 출력을 통해 디스플레이 장치로 전송되고 있는 이미지를 반환합니다. OpenGL-ES 그래픽 하드웨어에서는 `'backBuffer'` 또는 `'drawBuffer'`를 제외한 모든 `'bufferName'` 설정이 무시되며, 이미지 데이터는 항상 `'drawBuffer'` 또는 `'backBuffer'` 중 하나에서 읽힙니다. 이는 이러한 임베디드 하드웨어의 피할 수 없는 시스템 제약입니다.

프레임 순차 스테레오(frame-sequential stereo) 모드가 활성화된 경우 `'frontLeftBuffer'`는 왼쪽 눈용으로 생성된 이미지를, `'frontRightBuffer'`는 오른쪽 눈 화면을 반환합니다. 이중 버퍼링(double-buffering)이 활성화된 경우 `'backBuffer'`, 즉 다음 `Screen('Flip')` 명령 이후 피험자가 보게 될 화면도 반환할 수 있으며, 프레임 순차 스테레오에서는 각각 `'backLeftBuffer'`와 `'backRightBuffer'`도 반환할 수 있습니다. `'frontBuffer'`와 `'backBuffer'` 이미지 및 이들의 스테레오 변형은 모두 시스템 프레임버퍼에 실제로 인코딩되어 그래픽 하드웨어의 비디오 출력으로 전송되는 최종 이미지를 반환합니다. 이러한 이미지는 Retina 디스플레이 처리, 기하 변환, 색상 변환, 특정 유형의 감마 보정, 스테레오 후처리, 또는 Bits#이나 Datapixx 같은 장치를 위한 특수 픽셀 인코딩 등 Psychtoolbox 이미징 파이프라인이 수행한 모든 후처리(post-processing)의 결과물입니다. 따라서 사용자가 온스크린 창에 직접 그린 것과 크기 및 형식이 다를 수 있습니다.

`'aux0Buffer'`~`'aux3Buffer'`는 OpenGL AUX 버퍼 0~3의 내용을 반환합니다. 자신이 무엇을 하고 있는지 정확히 아는 경우에만 AUX 버퍼를 조회하십시오. 그렇지 않으면 스크립트가 충돌(crash)할 수 있습니다. 이 기능은 주로 PTB 내부 디버깅 용도입니다.

이미징 파이프라인이 활성화된 경우 `'drawBuffer'`를 요청하여 파이프라인 처리 이전의 미처리 백버퍼(unprocessed backbuffer) 내용을 반환받을 수도 있습니다.

이미징 파이프라인이 활성화된 경우 `'backBuffer'`를 조회할 때는 `Screen('Flip')`, `Screen('AsyncFlipBegin')` 또는 `Screen('DrawingFinished')`를 호출한 뒤에만 최신 결과를 얻을 수 있으며, 그렇지 않으면 오래된(stale) 결과를 얻게 될 수 있습니다. PTB 자체 구현 프레임 순차 스테레오(homegrown frame-sequential stereo) 모드를 사용하는 경우, `Screen('Flip')` 또는 `Screen('DrawingFinished')` 이후에 `'backLeftBuffer'`와 `'backRightBuffer'`를 조회하는 것은 명확히 정의되지만, `'frontLeftBuffer'`, `'frontRightBuffer'` 또는 `'frontBuffer'`를 조회하면 왼쪽·오른쪽 스테레오 이미지의 할당이 거의 우연에 따라 결정되어 왼쪽과 오른쪽 버퍼 이미지가 실수로 뒤바뀌어 반환될 수 있습니다.

`"moviePtr"`는 비디오 프레임을 추가할 동영상의 선택적 핸들입니다. 이 핸들은 동영상을 생성할 때 `Screen('CreateMovie')` 함수에서 얻을 수 있습니다. 기본값으로는 `Screen('CreateMovie')`로 생성한 첫 번째 동영상에 프레임이 추가됩니다.

`"frameduration"`은 추가되는 비디오 프레임의 표시 지속 시간을 동영상 프레임 간격 단위로 선택적으로 정의합니다. `"frameduration"`에 대한 자세한 설명은 `'CreateMovie'`의 도움말을 참고하십시오.

동영상 이미지는 픽셀 색상 성분당 8비트 또는 16비트 해상도로 저장됩니다. 이미지는 1채널(RED), 3채널(RGB) 또는 4채널(RGBA) 프레임으로 저장됩니다. 채널 수와 비트 깊이는 `Screen('CreateMovie')` 호출 시 선택되며 이후 동영상 전체에서 고정됩니다. OpenGL-ES 하드웨어는 RGB 또는 RGBA 형식의 8비트 저장만 지원합니다. 모든 비디오 코덱이 무손실 인코딩이나 모든 색상 채널의 인코딩을 지원하는 것은 아닙니다.

동영상 생성에 대한 도움말은 `Screen('CreateMovie?')`를 참고하십시오.

### 관련 항목 (See also)

`PutImage`, `CopyWindow`, `CreateMovie`, `FinalizeMovie`
