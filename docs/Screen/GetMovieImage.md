# Screen('GetMovieImage') — 동영상 프레임을 텍스처로 가져오기

> 📘 원문 번역본: [Screen('GetMovieImage') — 원문 충실 번역](../../docs-full-ko/Screen/GetMovieImage.md)

동영상 객체 `moviePtr`에서 다음(또는 지정 시각의) 비디오 프레임을 가져와 온스크린 창 `windowPtr`에 표시할 텍스처 핸들 `texturePtr`을 반환합니다.

## 자주 쓰는 예시

```matlab
[frameTexture, frameTimeIndex] = Screen('GetMovieImage', window, moviePtr);     % 새 프레임이 준비될 때까지 대기
[frameTexture, frameTimeIndex] = Screen('GetMovieImage', window, moviePtr, 0);  % 대기 없이 폴링(없으면 0, 끝이면 -1)
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 프레임을 표시할 온스크린 창 핸들 | 생략 불가 |
| `moviePtr` | 프레임을 가져올 동영상 객체 핸들 | 생략 불가 |
| `waitForImage` | `1`: 새 프레임이 준비될 때까지 대기, `0`: 대기 없이 폴링(없으면 `0`, 비반복 종료 시 `-1`) | `1` |
| `fortimeindex` | 다음 순서 대신 가져올 목표 시점 (초 단위, 가장 가까운 프레임 요청) | 다음 순서 프레임 |
| `specialFlags` | 텍스처 생성 옵션 (`1`: `GL_TEXTURE_2D`, `2`: 최고 공간 정밀도, `8`: 자동 밉맵 방지, `32`: 일괄 `Close` 방지) | `0` |
| `specialFlags2` | 추가 동작 옵션 (`1`: `timeindex = 0` 고정·누락 감지기 끔, `2`: 텍스처 미생성 후 핸들 `1` 반환) | `0` |

반환값 `[texturePtr, timeindex]` 중 `timeindex`는 동영상 시작 대비 해당 프레임의 정확한 제시 타임스탬프입니다(`specialFlags2 = 1`이면 항상 `0`).

## 주의할 점

- `fortimeindex`는 재생이 정지된 상태이거나 GStreamer에서 `async` 플래그와 충분한 버퍼링으로 정방향 재생할 때만 동작하며, 그 외에는 조용히 무시됩니다. 반드시 반환된 `timeindex`가 요청한 시점과 맞는지 확인합니다.
- `waitForImage = 0`으로 폴링할 때는 새 프레임이 아직 없으면 `0`, 반복 모드가 아닌 동영상이 끝에 도달하면 `-1`이 반환되므로 유효한 텍스처 핸들(`> 0`)인지 확인한 뒤 그립니다.
- `specialFlags = 1`(`GL_TEXTURE_2D`)은 `specialFlags = 2`나 `OpenMovie`의 `pixelFormat > 4` 옵션과 함께 쓰면 잘 지원되지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-GetMovieImage](https://psychtoolbox.org/docs/Screen-GetMovieImage) · 확인: 2026-12-24 · 관련: [OpenMovie](OpenMovie.md), [PlayMovie](PlayMovie.md), [CloseMovie](CloseMovie.md), [GetMovieTimeIndex](GetMovieTimeIndex.md), [SetMovieTimeIndex](SetMovieTimeIndex.md)</sub>
