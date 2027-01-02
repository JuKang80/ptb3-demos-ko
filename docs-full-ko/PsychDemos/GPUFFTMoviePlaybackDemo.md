# GPUFFTMoviePlaybackDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GPUFFTMoviePlaybackDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GPUFFTMoviePlaybackDemo — GPGPU 2D-FFT 실시간 동영상 필터링 데모](../../docs/PsychDemos/GPUFFTMoviePlaybackDemo.md)

---

##### > Psychtoolbox > PsychDemos > GPGPUDemos

`GPUFFTMoviePlaybackDemo` — 2D-FFT를 이용한 실시간 필터링에 GPGPU 컴퓨팅을 사용하는 방법을 시연합니다.

이 데모는 무료 오픈소스(FOSS) `GPUmat` 툴박스를 사용해 동영상 파일에 GPU 가속 2D FFT, 주파수 공간 필터링, 2D 역 FFT를 수행합니다. `GPUmat`을 사용하면 지원되는 NVidia GPU(GeForce-8000 시리즈 이상, 즉 Direct3D-10 또는 OpenGL-3 지원 GPU)에서 NVidia의 CUDA GPU 컴퓨팅 프레임워크를 활용할 수 있습니다.

동영상 내용이 담긴 Psychtoolbox 부동소수점 텍스처(floating point texture)를 GPU에 저장·처리되는 `GPUsingle` 데이터 형식의 행렬로 `GPUmat`에 효율적으로 전달하는 방법을 보여 줍니다. 그런 다음 `GPUmat`의 FFT 루틴으로 정방향/역방향 FFT와 행렬 조작을 수행하고, 최종 이미지를 화면 표시용 새 부동소수점 텍스처로 Psychtoolbox에 반환합니다. 비교 기준을 위해 CPU에서 MATLAB/Octave의 일반 FFT 루틴으로 동일한 단계를 함께 수행합니다.

무료로 다운로드할 수 있는 NVidia CUDA-5.0 SDK/Runtime, 무료 오픈소스 `GPUmat` 툴박스, 그리고 CUDA 연산을 지원하는 NVidia 그래픽 카드가 필요합니다.

### 사용법 (Usage)

```matlab
GPUFFTMoviePlaybackDemo([usegpu=1][, showfft=0][, fwidth=11][, roi][, depth=1][, moviename])
```

### 매개변수 (Parameters)

- `usegpu`: `0`이면 CPU에서 일반 MATLAB/Octave FFT를 사용하고, `1`이면 GPU에서 `GPUmat`을 사용합니다. (기본값: `1`)
- `showfft`: `usegpu=1` 모드에서 `1`로 설정하면 동영상의 진폭 스펙트럼(amplitude spectrum)을 표시합니다. (기본값: `0`)
- `fwidth`: 주파수 공간 단위(frequency space units)로 지정하는 저역 통과 필터 커널(low-pass filter kernel)의 너비입니다. (기본값: `11`)
- `roi`: 표시할 관심 영역(region of interest)입니다. (예: `[0,0,640,480]`)
- `depth`: `1`은 흑백(Mono), `3`은 컬러(color) 처리를 지정합니다. (기본값: `1`)
- `moviename`: 동영상 파일을 선택하기 위한 이름 문자열입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/GPGPUDemos/GPUFFTMoviePlaybackDemo.m`
