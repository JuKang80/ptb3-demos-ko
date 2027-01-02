# GPUFFTDemo1 — GPGPU 2D-FFT 정적 이미지 필터링 벤치마크 데모

> 📘 원문 번역본: [GPUFFTDemo1 — 원문 충실 번역](../../docs-full-ko/PsychDemos/GPUFFTDemo1.md)

`GPUmat` 툴박스를 이용해 Psychtoolbox 부동소수점 `Texture`를 GPU 행렬(`GPUsingle`)로 넘기고, CUDA 가속 2D-FFT 저역 통과 필터링과 역 FFT를 수행한 뒤 다시 `Texture`로 표시합니다. 비교를 위해 CPU의 일반 MATLAB/Octave FFT 성능도 함께 측정합니다.

## 자주 쓰는 예시

```matlab
GPUFFTDemo1;      % 기본 저역 통과 필터 너비(fwidth=11)로 벤치마크 실행
GPUFFTDemo1(25);  % 필터 커널 너비를 25로 넓혀 덜 흐린 결과 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `fwidth` | 주파수 공간 단위로 지정하는 저역 통과(low-pass) 필터 커널 너비 | `11` |

## 주의할 점

- CUDA 연산을 지원하는 NVIDIA GPU(GeForce 계열), NVIDIA CUDA-5.0 SDK/런타임, 무료 오픈소스 `GPUmat` 툴박스가 모두 필요합니다.
- OpenGL 텍스처와 GPU 행렬 간 데이터 복사 과정은 `GPUTypeFromToGL` 기반으로 처리됩니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/GPGPUDemos/GPUFFTDemo1.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GPUFFTDemo1](https://psychtoolbox.org/docs/GPUFFTDemo1) · 확인: 2026-12-26 · 관련: [GPGPUDemos](GPGPUDemos.md), [GPUFFTMoviePlaybackDemo](GPUFFTMoviePlaybackDemo.md), [GPUFFTVideoCaptureDemo](GPUFFTVideoCaptureDemo.md), [GPUTypeFromToGL](GPUTypeFromToGL.md)</sub>
