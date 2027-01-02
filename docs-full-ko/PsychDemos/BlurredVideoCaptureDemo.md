# BlurredVideoCaptureDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/BlurredVideoCaptureDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [BlurredVideoCaptureDemo — GPU 실시간 비디오 필터 데모](../../docs/PsychDemos/BlurredVideoCaptureDemo.md)

---

##### > Psychtoolbox > PsychDemos

`BlurredVideoCaptureDemo` — 비디오 캡처 이미지에 이미지 필터를 적용하는 방법을 보여 줍니다.

이 데모는 연결된 기본 카메라에서 캡처한 실시간 비디오 스트림에 2D 합성곱 커널(2D convolution kernels)을 적용하는 방법을 시연합니다. 합성곱 연산은 MATLAB/Octave가 CPU에서 수행하는 것이 아니라 훨씬 높은 속도를 낼 수 있도록 GPU에서 하드웨어 가속으로 실행됩니다.

### 사용법 (Usage)

```matlab
BlurredVideoCaptureDemo([filtertype=1][, kwidth=11][, deviceIndex=0])
```

### `filtertype` (선택)

- `0` = 없음(None).
- `1` = 가우시안 블러(Gaussian blur) — 기본값입니다.
- `2` = Prewitt 연산자(Prewitt operator).
- `3` = Unsharp 연산자(Unsharp operator).
- `4` = Sobel 연산자(Sobel operator).
- `5` = Log 연산자(Log operator).

필터는 `fspecial()` 함수로 선택되어 적절한 합성곱 커널로 변환됩니다. `fspecial()`을 사용하려면 MATLAB Image Processing Toolbox 또는 이에 해당하는 Octave 패키지가 설치되어 있어야 할 수 있습니다.

- `kwidth`: 선택 사항인 픽셀 단위의 합성곱 커널 너비입니다. 기본값은 `11`입니다.
- `deviceIndex`: 선택 사항인 비디오 캡처 장치 인덱스입니다. 기본값은 자동 선택되는 기본 비디오 소스입니다.

아무 키나 누르면 데모가 종료됩니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/BlurredVideoCaptureDemo.m`
