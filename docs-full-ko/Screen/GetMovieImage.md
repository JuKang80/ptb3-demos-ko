# Screen('GetMovieImage') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-GetMovieImage
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('GetMovieImage') — 동영상 프레임을 텍스처로 가져오기](../../docs/Screen/GetMovieImage.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
[ texturePtr [timeindex]]=Screen('GetMovieImage', windowPtr, moviePtr, [waitForImage=1], [fortimeindex], [specialFlags = 0] [, specialFlags2 = 0]);
```

온스크린 창 `'windowPtr'`에서 시각적 재생·표시를 수행하기 위해 동영상 객체 `'moviePtr'`로부터 새 텍스처 이미지를 가져오려 시도하며, 성공적으로 완료되면 텍스처 핸들 `'texturePtr'`을 반환합니다.

`'waitForImage'`를 `1`(기본값)로 설정하면 새 이미지가 준비될 때까지 함수가 대기합니다. `0`으로 설정하면 새 이미지가 있는지 확인(poll)만 합니다. 준비된 이미지가 없으면 `texturePtr`로 `0`을 반환하며, 동영상이 끝에 도달했고 반복(loop) 모드가 아니어서 앞으로도 준비될 이미지가 없다면 `-1`을 반환합니다.

`'fortimeindex'`를 지정하면 다음 이미지를 요청하는 대신 초(second) 단위 시각 `'fortimeindex'`에 가장 가까운 이미지를 요청합니다. `'fortimeindex'`는 재생이 중지된 모든 경우, 또는 GStreamer 재생 엔진을 사용해 순방향 재생이 활성화되어 있고 적합한 동영상 파일 형식에서 `async` 플래그와 충분한 버퍼링을 활성화해 동영상을 열어 비디오 프레임을 비동기적으로 가져오는 경우에만 사용됩니다. 그 밖의 모든 경우에는 `'fortimeindex'`가 별도 경고 없이 무시됩니다. 따라서 `'fortimeindex'`를 사용하기로 선택했다면 반환된 동영상 프레임의 타임스탬프가 실제로 지정한 `'fortimeindex'` 값을 만족하는지 항상 확인해야 합니다.

(선택적) 반환값 `'timeindex'`는 반환된 이미지가 동영상 시작 시점을 기준으로 언제 표시되어야 하는지를 나타내는 정확한 시각, 즉 프레젠테이션 타임스탬프(presentation timestamp)를 담고 있습니다.

`'specialFlags'`(선택 사항)는 반환되는 텍스처에 대한 특수 요구 사항을 인코딩합니다. `1`로 설정하면 텍스처를 `GL_TEXTURE_2D` 텍스처로 생성하려 시도합니다. 다만 이 설정은 `2` 설정(아래 참조)이나 `Screen('OpenMovie')`에서 특수 `'pixelFormat' > 4`를 사용하는 경우와는 잘 호환되지 않습니다. `2`로 설정하면 가능한 최고 수준의 공간 정밀도로 그릴 수 있도록 텍스처를 준비할 것을 요청합니다. 자세한 내용은 `Screen('MakeTexture')`의 `'specialFlags' == 2` 설명을 참고하십시오. `'specialFlags' == 8`은 `GL_TEXTURE_2D` 텍스처에 대한 자동 밉맵(mipmap) 생성을 방지합니다. `'specialFlags' == 32`는 `Screen('Close')` 호출로 해당 텍스처가 닫히지 않도록 방지합니다.

`'specialFlags2'`(선택 사항)는 추가 특수 플래그입니다. `1`로 설정하면 함수가 `'timeindex'`에 프레젠테이션 타임스탬프를 반환하지 않도록 지시합니다. 이는 `'timeindex'`가 항상 `0`으로 반환되며 내장된 프레임 누락 감지기(skipped frame detector)도 함께 비활성화됨을 의미합니다. 저사양 시스템에서 매우 부하가 큰 동영상을 재생할 때 약간의 연산 시간을 절약할 수도 있고 그렇지 않을 수도 있으며, 효과는 여러 요인에 따라 달라집니다.

`2`로 설정하면 실제 비디오 텍스처의 생성과 반환을 건너뛰고, 대신 텍스처 핸들로 `1`을 반환하며 텍스처를 생성하지 않습니다. 이는 단일 프레임을 건너뛰며 동영상에서 빠르고 세밀하게 순방향 탐색(forward seeking)을 수행하거나 벤치마킹을 할 때 유용합니다.

### 관련 항목 (See also)

[CloseMovie](CloseMovie.md), `PlayMovie`, [GetMovieImage](GetMovieImage.md), [GetMovieTimeIndex](GetMovieTimeIndex.md), `SetMovieTimeIndex`
