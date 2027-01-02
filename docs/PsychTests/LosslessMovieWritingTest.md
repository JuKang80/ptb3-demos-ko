# LosslessMovieWritingTest — 무손실 동영상 인코딩·디코딩 검증 테스트

> 📘 원문 번역본: [LosslessMovieWritingTest — 원문 충실 번역](../../docs-full-ko/PsychTests/LosslessMovieWritingTest.md)

`Screen`의 동영상 쓰기 기능과 GStreamer 비디오 코덱을 실행해 테스트 영상이 정보 손실 없이 동영상 파일로 인코딩되고 다시 디코딩되는지 검증하는 테스트 함수입니다.

## 자주 쓰는 예시

```matlab
LosslessMovieWritingTest;                          % 기본 avenc_huffyuv 코덱으로 8 bpc RGB 테스트
LosslessMovieWritingTest('avenc_sgi', 3, 8);       % avenc_sgi 코덱으로 RGB 무손실 테스트
LosslessMovieWritingTest('avenc_huffyuv', 1, 16);  % 16 bpc 회색조 무손실 테스트
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `codec` | 테스트할 GStreamer 비디오 코덱 이름 (`'avenc_huffyuv'`, `'avenc_sgi'`, `'avenc_ljpeg'` 등) | `'avenc_huffyuv'` |
| `nrchannels` | 색 채널 수 (`8 bpc`: `1`=회색조/`3`=RGB/`4`=RGBA, `16 bpc`: `1` 또는 `3`만 가능) | `3` |
| `bpc` | 채널당 색 인코딩 비트 깊이 (`8` 또는 `16`) | `8` |

## 주의할 점

- `avenc_ljpeg`는 무손실이지만 PTB GStreamer 재생으로 디코딩할 수 없으며, `avenc_sgi` 및 PTB 전용 16 bpc 인코딩 동영상은 Psychtoolbox에서만 읽을 수 있습니다. 대부분 코덱은 Alpha 채널을 버리므로 `nrchannels = 4`는 Alpha 무결성을 실제로 검증하지 못합니다. 16 bpc 모드에서는 1채널 회색조 높이가 3의 배수(높이×2/3가 정수)여야 하고, 3채널 RGB 너비는 대부분 코덱에서 2048픽셀을 넘지 않아야 합니다.
- 현재 작업 디렉터리에 용량이 매우 큰 임시 테스트 동영상 파일을 생성하며 테스트 종료 후에도 삭제하지 않고 남겨 두므로 디스크 여유 공간을 확보하고 실행 후 직접 정리해야 합니다.
- 최소 4096×4096 픽셀 Texture를 처리할 수 있는 GPU가 필요하며, 8 bpc 초과 테스트에는 부동소수점 Texture를 지원하는 GPU가 필요합니다. 파일 위치는 `Psychtoolbox/PsychTests/LosslessMovieWritingTest.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/LosslessMovieWritingTest](https://psychtoolbox.org/docs/LosslessMovieWritingTest) · 확인: 2026-12-25 · 관련: [CreateMovie](../Screen/CreateMovie.md), [AddFrameToMovie](../Screen/AddFrameToMovie.md), [FinalizeMovie](../Screen/FinalizeMovie.md), [OpenMovie](../Screen/OpenMovie.md)</sub>
