# GPGPUDemos — GPGPU 범용 GPU 컴퓨팅 데모 모음

> 📘 원문 번역본: [GPGPUDemos — 원문 충실 번역](../../docs-full-ko/PsychDemos/GPGPUDemos.md)

자극 제시 과정에서 현대 GPU의 대규모 병렬 연산(GPGPU)을 활용하는 Psychtoolbox 데모 폴더(`PsychDemos/GPGPUDemos/`) 안내입니다. 정적 이미지·동영상·실시간 카메라 영상의 GPU 가속 2D-FFT 필터링 예제를 포함합니다.

## 자주 쓰는 예시

```matlab
GPUFFTDemo1;               % 정적 이미지 2D-FFT GPU 가속 벤치마크
GPUFFTMoviePlaybackDemo;   % 동영상 재생 중 실시간 2D-FFT 필터링
GPUFFTVideoCaptureDemo;    % 라이브 카메라 피드 실시간 2D-FFT 필터링
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `(폴더 개요)` | 직접 호출하는 함수가 아니라 하위 GPGPU 데모 3종의 목록 문서 | — |

## 주의할 점

- 포함된 데모는 모두 CUDA 연산을 지원하는 NVIDIA GPU와 MATLAB용 무료 오픈소스 `GPUmat` 툴박스 설치가 필요합니다.
- 실제 실행 옵션과 필터 설정은 `GPUFFTDemo1`, `GPUFFTMoviePlaybackDemo`, `GPUFFTVideoCaptureDemo` 문서를 참고합니다.
- 폴더 목차 파일 위치는 `Psychtoolbox/PsychDemos/GPGPUDemos/Contents.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GPGPUDemos](https://psychtoolbox.org/docs/GPGPUDemos) · 확인: 2026-12-26 · 관련: [GPUFFTDemo1](GPUFFTDemo1.md), [GPUFFTMoviePlaybackDemo](GPUFFTMoviePlaybackDemo.md), [GPUFFTVideoCaptureDemo](GPUFFTVideoCaptureDemo.md), [GPUTypeFromToGL](GPUTypeFromToGL.md), [PsychGPGPU](PsychGPGPU.md)</sub>
