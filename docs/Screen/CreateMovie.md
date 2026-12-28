# Screen('CreateMovie') — 새 동영상 파일 생성

> 📘 원문 번역본: [Screen('CreateMovie') — 원문 충실 번역](../../docs-full-ko/Screen/CreateMovie.md)

지정한 파일명과 인코딩 옵션으로 새 동영상 파일을 생성하고 동영상 핸들 `moviePtr`을 반환합니다. `CreateMovie` → `AddFrameToMovie` → `FinalizeMovie` 순서로 동영상을 녹화합니다.

## 자주 쓰는 예시

```matlab
moviePtr = Screen('CreateMovie', window, 'stimulus.mov', 1280, 720, 60);
moviePtr = Screen('CreateMovie', window, 'hq_stimulus.mov', [], [], 60, 'EncodingQuality=1.0');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `windowPtr` | 동영상 생성 기준이 되는 창 핸들 | 생략 불가 |
| `movieFile` | 새로 생성할 동영상 파일 경로 | 생략 불가 |
| `width` | 비디오 프레임 너비 (픽셀) | `windowPtr` 창 너비 |
| `height` | 비디오 프레임 높이 (픽셀) | `windowPtr` 창 높이 |
| `frameRate` | 재생 프레임률이자 프레임 지속 시간 분해능 (`1 / frameRate`초) | `30` |
| `movieOptions` | `keyword=parm` 쌍으로 추가 인코딩 옵션을 지정하는 문자열 | 기본 옵션 |
| `numChannels` | 인코딩할 이미지 채널 수 (`1`: 회색조/빨강, `3`: RGB, `4`: RGBA) | `4` |
| `bitdepth` | 채널당 색상·휘도 비트 해상도 (`8` 또는 일반 OpenGL에서 `16`) | `8` |

주요 `movieOptions` 키워드:
- `EncodingQuality=x`: 인코딩 품질을 `0.0`(최저) ~ `1.0`(거의 무손실) 범위로 지정합니다(기본값 `0.5`).
- `UsePTB16BPC`: `1`·`3`채널에서 PTB 전용 `16 bpc` 형식으로 저장합니다(외부 플레이어에서는 열리지 않음).

## 주의할 점

- 현재는 단일 트랙 비디오 인코딩만 지원합니다. 오디오 트랙을 추가하려면 `Screen('AddAudioBufferToMovie')`를 함께 사용하고, GStreamer 상세 옵션은 `help VideoRecording`을 참고합니다.
- OpenGL-ES는 `numChannels` `3`·`4`와 `8 bpc`만 지원합니다. 일반 OpenGL에서도 코덱이 `1`채널·알파 채널·`16 bpc`를 지원하지 않으면 쓰기가 실패하거나 정밀도·채널이 조용히 버려질 수 있습니다.
- 대부분 비디오 코덱은 손실 압축을 쓰며 알 수 없는 `movieOptions` 키워드는 경고 없이 무시합니다. 높은 충실도가 필요하면 인코딩한 동영상을 다시 디코딩해 원본과 대조 검증합니다.

---
<sub>출처: [psychtoolbox.org/docs/Screen-CreateMovie](https://psychtoolbox.org/docs/Screen-CreateMovie) · 확인: 2026-12-24 · 관련: [AddFrameToMovie](AddFrameToMovie.md), [AddAudioBufferToMovie](AddAudioBufferToMovie.md), [FinalizeMovie](FinalizeMovie.md), [CloseMovie](CloseMovie.md), [PlayMovie](PlayMovie.md), [GetMovieImage](GetMovieImage.md), [GetMovieTimeIndex](GetMovieTimeIndex.md), [SetMovieTimeIndex](SetMovieTimeIndex.md)</sub>
