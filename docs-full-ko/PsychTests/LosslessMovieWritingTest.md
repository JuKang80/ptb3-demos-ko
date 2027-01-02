# LosslessMovieWritingTest — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/LosslessMovieWritingTest
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [LosslessMovieWritingTest — 무손실 동영상 인코딩·디코딩 검증 테스트](../../docs/PsychTests/LosslessMovieWritingTest.md)

---

##### > Psychtoolbox > PsychTests

`LosslessMovieWritingTest` - 동영상 파일의 무손실 비디오 인코딩 및 디코딩을 테스트합니다.

```matlab
LosslessMovieWritingTest([codec=avenc_huffyuv][, nrchannels=3][, bpc=8])
```

이 테스트는 다양한 GStreamer 비디오 코덱으로 `Screen`의 동영상 쓰기 기능을 실행해 보고, 특정 코덱이 정보 손실 없이 비디오를 동영상 파일로 인코딩할 수 있는지 테스트하기 위한 것입니다.

테스트 이미지를 생성해 동영상 파일로 인코딩/기록한 다음, 동영상 파일에서 다시 읽어 들여 원본 테스트 이미지와 비교합니다. 무손실 인코딩이 정상 동작했다면 두 이미지는 완전히 동일해야 합니다.

### 선택적 매개변수

- `'codec'`: 사용할 비디오 코덱 이름입니다. 기본값은 무손실 FFMpeg Huffman 인코더를 사용하는 `avenc_huffyuv`입니다. `avenc_ljpeg`도 무손실 코덱의 또 다른 선택지이지만, `avenc_ljpeg`는 Psychtoolbox의 GStreamer 동영상 재생 함수로 디코딩할 수 없습니다. 또 다른 무손실 코덱인 `'avenc_sgi'`는 무손실 인코딩과 비교적 높은 압축률을 제공하지만, 이 코덱의 동영상 파일은 다른 도구가 아닌 Psychtoolbox에서만 읽을 수 있습니다.
- `'nrchannels'`: 테스트할 색상 채널 수입니다. 8 bpc에서는 그레이스케일, RGB, RGBA 인코딩을 위해 `1`, `3`, `4`가 가능합니다. 16 bpc 인코딩에서는 `1` 또는 `3` 채널만 가능합니다. 대부분의 코덱은 실제로 Alpha 채널을 인코딩하지 못하고 폐기하므로, `nrchannels=4`는 실제로 Alpha 채널의 무결성을 검증하지 않는다는 점에 유의하십시오.
- `'bpc'`: 색상 인코딩의 비트 심도입니다. 기본값은 정상 동작해야 하는 `8`입니다. 16 bpc 테스트를 위해 허용되는 다른 옵션은 `16`입니다. 그러나 대부분의 코덱은 16 bpc를 인코딩할 수 없어 정밀도를 8 bpc 이하로 낮춥니다. 무손실 16 bpc를 처리하기 위해 Psychtoolbox 독자 16 bpc 인코딩을 사용하는 방법과 디코딩 방법은 이 스크립트의 코드를 확인하십시오. 이 독자 인코딩으로 만들어진 동영상은 Psychtoolbox만 처리할 수 있으며 다른 서드파티 도구는 처리할 수 없습니다. 16 bpc 모드의 기타 제약 사항: 1계층 그레이스케일 이미지는 `height * 2/3`이 정수 값이 되는 높이를 가져야 합니다. 3계층 RGB 이미지는 대부분의 코덱에서 사용하려면 너비가 2048픽셀을 초과하지 않아야 합니다.

이 테스트 스크립트는 현재 작업 디렉터리에 (잠재적으로 매우 큰) 임시 테스트 파일을 생성하며 테스트 후에도 그대로 남겨 둡니다.

최소 4096 × 4096 픽셀 Texture를 처리할 수 있는 GPU가 필요하며, 그렇지 않으면 테스트가 실패합니다. 또한 8 bpc를 초과하는 테스트를 위해서는 GPU가 부동소수점 Texture를 지원해야 합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychTests/LosslessMovieWritingTest.m`
