# GPUFFTMoviePlaybackDemo — GPGPU 2D-FFT 실시간 동영상 필터링 데모

> 📘 원문 번역본: [GPUFFTMoviePlaybackDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/GPUFFTMoviePlaybackDemo.md)

재생 중인 동영상 프레임에 `GPUmat` 기반 2D-FFT 저역 통과 필터링과 역 FFT를 실시간으로 적용해 화면에 표시합니다. `usegpu=0`으로 설정하면 CPU의 일반 MATLAB/Octave FFT 처리 속도와 직접 비교할 수 있습니다.

## 자주 쓰는 예시

```matlab
GPUFFTMoviePlaybackDemo;                            % 기본 동영상에 GPU 2D-FFT 필터링 적용
GPUFFTMoviePlaybackDemo(1, 1, 15, [0 0 640 480], 3); % 컬러(depth=3) 및 진폭 스펙트럼 표시
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `usegpu` | `1`이면 GPU(`GPUmat`) FFT, `0`이면 CPU 일반 FFT 사용 | `1` |
| `showfft` | `1`이면 `usegpu=1` 모드에서 동영상의 진폭 스펙트럼을 표시 | `0` |
| `fwidth` | 주파수 공간 단위의 저역 통과 필터 커널 너비 | `11` |
| `roi` | 화면에 표시할 관심 영역 사각형(예: `[0 0 640 480]`) | `[]` (전체) |
| `depth` | 색상 채널 처리 모드(`1`: 흑백 모노, `3`: 컬러) | `1` |
| `moviename` | 재생할 동영상 파일 경로 문자열 | 기본 데모 동영상 |

## 주의할 점

- CUDA 연산을 지원하는 NVIDIA GPU(GeForce 계열), NVIDIA CUDA-5.0 SDK/런타임, 무료 오픈소스 `GPUmat` 툴박스가 필요합니다.
- 동영상 프레임을 GPU `GPUsingle` 행렬로 넘겼다가 새 부동소수점 `Texture`로 되돌리는 파이프라인을 사용하므로 `depth=3` 컬러 모드에서는 연산량이 3배 가까이 늘어납니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/GPGPUDemos/GPUFFTMoviePlaybackDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GPUFFTMoviePlaybackDemo](https://psychtoolbox.org/docs/GPUFFTMoviePlaybackDemo) · 확인: 2026-12-26 · 관련: [GPGPUDemos](GPGPUDemos.md), [GPUFFTDemo1](GPUFFTDemo1.md), [GPUFFTVideoCaptureDemo](GPUFFTVideoCaptureDemo.md), [OpenMovie](../Screen/OpenMovie.md)</sub>
