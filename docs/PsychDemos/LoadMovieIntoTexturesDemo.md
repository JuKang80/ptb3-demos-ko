# LoadMovieIntoTexturesDemo — 동영상을 텍스처로 미리 불러오는 데모

> 📘 원문 번역본: [LoadMovieIntoTexturesDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/LoadMovieIntoTexturesDemo.md)

시행 시작 전에 동영상 전체를 표준 Psychtoolbox `Texture`로 미리 불러온 뒤 원하는 순서와 속도로 정밀하게 제시하는 데모입니다. 동영상 형식·코덱별 로딩 및 표시 성능을 벤치마크하는 모드도 제공합니다.

## 자주 쓰는 예시

```matlab
LoadMovieIntoTexturesDemo;                          % 번들된 DualDiscs 동영상을 텍스처로 불러와 재생
LoadMovieIntoTexturesDemo('clip.mov', 0, 5, 0, 1);  % 앞 5초 구간 로딩·표시 속도 벤치마크
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `moviename` | 사용할 동영상 파일 이름 | PTB 번들 DualDiscs 동영상 |
| `fromTime` | 텍스처로 읽기 시작할 시점(초, `indexisFrames=1`이면 0 시작 프레임 인덱스) | `0` (시작) |
| `toTime` | 텍스처로 읽을 종료 시점(초, `indexisFrames=1`이면 프레임 인덱스) | 동영상 끝 |
| `indexisFrames` | `1`이면 `fromTime`/`toTime`을 프레임 인덱스로 해석, `2`이면 타임스탬프가 깨진 동영상에서 조기 중단 방지를 위해 제시 타임스탬프 무시 | `0` |
| `benchmark` | `1` 로딩·VBL 비동기 최대 표시 속도 측정, `2` 로딩 중 키 검사 생략, `3` 텍스처 즉시 폐기 경로 테스트, `4` 텍스처 생성 생략해 순수 디코더 성능만 측정 | `0` |
| `async` | `4`로 설정하면 디코딩 엔진이 `preloadSecs`초 분량을 미리 버퍼링(순수 영상 재생 전용) | `0` |
| `preloadSecs` | `async=4`일 때 미리 버퍼링할 최대 초 수(`-1`은 무제한) | `1` |
| `specialflags` | `OpenMovie` 특수 플래그(`1` GPU 지원 시 YUV 텍스처, `4` 내장 YUV 디코더 강제) | `0` |
| `pixelFormat` | 생성할 비디오 텍스처 형식(`1` 회색조, `2` 휘도+Alpha, `3` RGB, `4` 8비트 RGBA, `5/6` YUV 계열; GPU·OS·코덱별 지원 상이) | `4` |

## 주의할 점

- 모든 프레임을 `Texture`로 메모리에 올려두므로 제시 타이밍과 순서를 자유롭게 제어할 수 있지만, 시행 전 로딩 시간이 길고 메모리 소비가 크며 오디오·영상 동기화 재생은 지원하지 않습니다.
- `async=4` 사전 버퍼링 모드 역시 오디오 동기화 재생에는 적합하지 않으며, 일부 `pixelFormat`과 `specialflags`는 GPU·OS·코덱 조합에 따라 지원되지 않을 수 있습니다.
- 스트리밍 방식의 일반 동영상 재생이 필요하면 `PlayMoviesDemo`를 참고합니다. 파일 위치는 `Psychtoolbox/PsychDemos/MovieDemos/LoadMovieIntoTexturesDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/LoadMovieIntoTexturesDemo](https://psychtoolbox.org/docs/LoadMovieIntoTexturesDemo) · 확인: 2026-12-26 · 관련: [PlayMoviesDemo](PlayMoviesDemo.md), [SimpleMovieDemo](SimpleMovieDemo.md), [OpenMovie](../Screen/OpenMovie.md), [GetMovieImage](../Screen/GetMovieImage.md), [CloseMovie](../Screen/CloseMovie.md)</sub>
