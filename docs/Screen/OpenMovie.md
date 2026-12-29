# Screen('OpenMovie') — 동영상 파일 열기

> 📘 원문 번역본: [Screen('OpenMovie') — 원문 충실 번역](../../docs-full-ko/Screen/OpenMovie.md)

온스크린 창 `windowPtr`에서 재생할 멀티미디어 파일을 GStreamer로 열고 동영상 핸들 `moviePtr`과 길이·프레임률·해상도·HDR 메타데이터를 반환합니다.

## 자주 쓰는 예시

```matlab
[moviePtr, movieDuration, movieFps, movieWidth, movieHeight] = Screen('OpenMovie', window, 'stimulus.mp4');
moviePtr = Screen('OpenMovie', window, 'stimulus.mp4', 0, 1, 2);  % 오디오 디코딩 생략 (specialFlags1 = 2)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 동영상을 재생할 온스크린 창 핸들 | 생략 불가 |
| `moviefile` | 열 멀티미디어 파일 경로 | 생략 불가 |
| `async` | `0`: 즉시 로드, `1`: 백그라운드 사전 로드, `2`: 동일 규격 후속 동영상 큐잉(`preloadSecs` 자리에 기존 `moviePtr` 전달), `4`: 느린 루프에서도 프레임 자동 드롭 금지 | `0` |
| `preloadSecs` | 미리 버퍼링할 최소 길이 (초; `-1`은 전체 버퍼링 시도) | `1` |
| `specialFlags1` | 합산 플래그 (`1`: YUV 디코딩, `2`: 오디오 끔, `4`: GPU 디코딩 끔, `8`: B-Frame 건너뜀, `16`: 셰이더·오프스크린용 즉시 변환, `32`/`64`/`128`: 반복 재생 전략, `256`: 디인터레이싱 끔, `512`: PTB `16 bpc`, `1024`: Bayer 디베이어링) | `0` |
| `pixelFormat` | 디코딩 픽셀 형식 (`1`: 휘도, `2`: LA, `3`: RGB, `4`: RGBA8, `5`: YUV 4:2:2, `6`: YUV-I420, `7`/`8`: Y8-Y800, `9`/`10`/`11`: 16비트 휘도/RGBA/RGB HDR) | SDR `4` / HDR `11` |
| `maxNumberThreads` | 멀티스레드 코덱 최대 디코딩 스레드 수 (`-1`: 코덱 기본값, `0`: 자동 최적, 양수 `n`: 최대 `n`개 제한) | `-1` |
| `movieOptions` | `:::`로 구분하는 `keyword=value` 추가 옵션 (`OverrideEOTF=14`/`15`, `AudioSink=...`) | 기본 옵션 |

반환값 `[moviePtr, duration, fps, width, height, count, aspectRatio, hdrStaticMetaData]` 중 `count`는 프레임을 직접 세어 구하므로 요청하면 열기 시간이 크게 늘어날 수 있으며, `hdrStaticMetaData`는 GStreamer `1.18` 이상에서 HDR 정적 메타데이터(`Valid` 등)를 제공합니다.

## 주의할 점

- 시스템에 GStreamer가 설치되어 있어야 합니다. Linux에서 `PsychPortAudio`와 동영상 재생을 함께 쓸 때 멈춤(hang)이 생기면 `specialFlags1 = 2`로 동영상 오디오 디코딩을 끄고, `preloadSecs = -1`은 긴 영상에서 메모리·디스크 부족을 일으킬 수 있으므로 주의합니다.
- 고속 셰이더 형식(`pixelFormat = 6`, `7`, `8`)의 텍스처에 직접 그리거나 `Screen('TransformTexture')`를 적용하면 큰 오버헤드가 생기며, 사용자 셰이더를 붙이면 내장 색 공간 변환 셰이더가 덮어쓰입니다.
- `specialFlags1 = 1024`(Bayer 디베이어링)는 `pixelFormat = 1`과 함께 써야 하고, `movieOptions`의 `OverrideEOTF`는 `pixelFormat = 11`에서만 허용됩니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-OpenMovie](https://psychtoolbox.org/docs/Screen-OpenMovie) · 확인: 2026-12-24 · 관련: [CloseMovie](CloseMovie.md), [PlayMovie](PlayMovie.md), [GetMovieImage](GetMovieImage.md), [GetMovieTimeIndex](GetMovieTimeIndex.md), [SetMovieTimeIndex](SetMovieTimeIndex.md)</sub>
