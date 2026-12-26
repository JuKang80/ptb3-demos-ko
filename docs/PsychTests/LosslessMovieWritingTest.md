# LosslessMovieWritingTest — 무손실 동영상 인코딩·디코딩 테스트

- 원문: https://psychtoolbox.org/docs/LosslessMovieWritingTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
LosslessMovieWritingTest([codec=avenc_huffyuv][, nrchannels=3][, bpc=8])
```

동영상 파일에서 영상을 무손실로 인코딩하고 디코딩하는지 테스트해요. 서로 다른 GStreamer 비디오 코덱으로 Screen의 동영상 쓰기 기능을 실행해, 특정 코덱이 정보 손실 없이 동영상 파일에 인코딩할 수 있는지 확인해요.

테스트 이미지를 만들어 동영상 파일에 인코딩해 쓰고, 다시 읽어 원본 테스트 이미지와 비교해요. 무손실 인코딩이 동작하면 두 이미지가 같아야 해요.

선택 파라미터는 이래요. `codec`은 사용할 비디오 코덱 이름으로 기본값은 무손실 FFmpeg Huffman 인코더인 avenc_huffyuv예요. avenc_ljpeg도 무손실 코덱이지만 Psychtoolbox의 GStreamer 동영상 재생 기능으로 디코딩할 수 없고, avenc_sgi는 무손실 인코딩과 비교적 높은 압축률을 제공하지만 그 동영상 파일은 Psychtoolbox로만 읽을 수 있어요.

`nrchannels`는 테스트할 색 채널 수로, 8bpc에서는 회색조·RGB·RGBA 인코딩에 1, 3, 4를 쓸 수 있고 16bpc 인코딩에서는 1이나 3만 가능해요. 대부분 코덱은 알파 채널을 실제로 인코딩하지 못하고 버리므로 nrchannels=4는 알파 채널 무결성을 실제로 검증하지 않아요.

`bpc`는 색 인코딩 비트 깊이로 기본값 8이 동작해야 하고, 16bpc 테스트에는 16을 쓸 수 있어요. 대부분 코덱은 16bpc를 인코딩하지 못해 정밀도를 8bpc 이하로 줄여요. Psychtoolbox 전용 16bpc 인코딩으로 무손실 16bpc를 처리하고 디코딩하는 방법은 스크립트 코드를 확인하라고 원문이 안내해요. 이 전용 인코딩 동영상은 Psychtoolbox만 처리할 수 있어요. 16bpc 모드의 다른 제약으로, 1레이어 회색조 이미지는 높이에 2/3를 곱한 값이 정수여야 하고, 3레이어 RGB 이미지는 대부분 코덱에서 너비가 2048픽셀을 넘으면 안 돼요.

이 테스트 스크립트는 잠재적으로 거대한 임시 테스트 파일을 현재 작업 디렉터리에 쓰고 테스트 뒤에도 남겨 둬요. 최소 4096x4096픽셀 텍스처를 처리할 수 있는 GPU가 필요하고, 그렇지 않으면 테스트가 실패해요. 8bpc 초과 테스트에는 부동소수점 텍스처를 지원하는 GPU도 필요해요.

원본 파일은 `Psychtoolbox/PsychTests/LosslessMovieWritingTest.m`이에요.

[역주] 원문은 "FFMpeg", "3rd party"로 적어요. FFmpeg와 third-party의 표기 차이예요.
