# GPUFFTDemo1 — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GPUFFTDemo1
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GPUFFTDemo1 — GPGPU 2D-FFT 정적 이미지 필터링 벤치마크 데모](../../docs/PsychDemos/GPUFFTDemo1.md)

---

##### > Psychtoolbox > PsychDemos > GPGPUDemos

```matlab
GPUFFTDemo1([fwidth=11])
```

2D-FFT에 GPGPU 컴퓨팅을 사용하는 방법을 시연합니다.

이 데모는 무료 오픈소스(FOSS) `GPUmat` 툴박스를 사용해 친숙한 토끼(bunnies) 이미지에 GPU 가속 2D FFT, 주파수 공간 필터링, 2D 역 FFT를 수행합니다. `GPUmat`을 사용하면 지원되는 NVidia GPU(GeForce-8000 시리즈 이상, 즉 Direct3D-10 또는 OpenGL-3 지원 GPU)에서 NVidia의 CUDA GPU 컴퓨팅 프레임워크를 활용할 수 있습니다.

토끼 이미지가 담긴 Psychtoolbox 부동소수점 텍스처(floating point texture)를 GPU에 저장·처리되는 `GPUsingle` 데이터 형식의 행렬로 `GPUmat`에 효율적으로 전달하는 방법을 보여 줍니다. 그런 다음 `GPUmat`의 FFT 루틴으로 정방향/역방향 FFT와 행렬 조작을 수행하고, 최종 이미지를 화면 표시용 새 부동소수점 텍스처로 Psychtoolbox에 반환합니다. 비교 기준을 위해 CPU에서 MATLAB/Octave의 일반 FFT 루틴으로 동일한 단계를 함께 수행합니다.

무료로 다운로드할 수 있는 NVidia CUDA-5.0 SDK/Runtime, 무료 오픈소스 `GPUmat` 툴박스, 그리고 CUDA 연산을 지원하는 NVidia 그래픽 카드가 필요합니다.

### 매개변수 (Parameters)

- `fwidth`: 주파수 공간 단위(frequency space units)로 지정하는 저역 통과 필터 커널(low-pass filter kernel)의 너비입니다. (기본값: `11`)

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/GPGPUDemos/GPUFFTDemo1.m`
