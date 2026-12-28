# Screen('AddAudioBufferToMovie') — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/Screen-AddAudioBufferToMovie
> 확인 날짜: 2026-12-29
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [Screen('AddAudioBufferToMovie') — 동영상에 오디오 샘플 추가](../../docs/Screen/AddAudioBufferToMovie.md)

---

##### Psychtoolbox > Screen.{mex*} 하위 함수

```matlab
Screen('AddAudioBufferToMovie', moviePtr, audioBuffer);
```

오디오 데이터 샘플로 채워진 버퍼를 동영상 `'moviePtr'`에 추가합니다.

이 동영상은 `'CreateMovie'`에서 동영상에 오디오 트랙을 기록할 수 있도록 활성화하는 옵션 문자열과 함께 생성되어 있어야 하며, 그렇지 않으면 이 함수는 실패합니다.

옵션 문자열에 `'AddAudioTrack'` 키워드를 추가하면 오디오 트랙 기록을 활성화할 수 있습니다.

또는 옵션 문자열이 `gst-launch` 스타일의 파이프라인 기술(pipeline description)이라면, 그 안에 `'name=ptbaudioappsrc'` 이름 옵션을 가진 파이프라인 요소가 하나 포함되어 있어야 합니다.

`'audioBuffer'`는 오디오 데이터를 담은 `'numChannels'`행 × `'numSamples'`열 크기의 `double` 행렬이어야 합니다. 각 행은 하나의 오디오 채널을 인코딩하고, 각 행의 열 원소는 하나의 샘플을 인코딩합니다. 예를 들어 `2 × 48000` 행렬은 2채널 스테레오 사운드 트랙의 48,000개 샘플을 인코딩합니다.

샘플 값은 `-1.0`과 `+1.0` 사이의 범위에 있어야 합니다.

오디오 버퍼는 해당 동영상에 맞는 사운드 형식으로 변환된 뒤, 오디오 트랙에 이미 저장되어 있는 오디오 샘플 뒤에 이어 붙여집니다.

### 관련 항목 (See also)

`FinalizeMovie`, [AddFrameToMovie](AddFrameToMovie.md), [CloseMovie](CloseMovie.md), `PlayMovie`, `GetMovieImage`, `GetMovieTimeIndex`, `SetMovieTimeIndex`
