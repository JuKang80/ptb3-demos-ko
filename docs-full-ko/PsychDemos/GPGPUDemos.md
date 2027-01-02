# GPGPUDemos — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GPGPUDemos
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GPGPUDemos — GPGPU 범용 GPU 컴퓨팅 데모 모음](../../docs/PsychDemos/GPGPUDemos.md)

---

##### > Psychtoolbox > PsychDemos > GPGPUDemos

`Psychtoolbox:PsychDemos:GPGPUDemos`

Psychtoolbox와 함께 GPGPU 컴퓨팅을 사용하는 데모들입니다.

이 데모들은 자극 제시 맥락에서 일반 목적 연산("GP")을 위해 대규모 병렬 컴퓨팅 하드웨어(대부분 최신 그래픽 처리 장치인 "GPU")를 활용하는 방법을 설명합니다.

현재 데모들은 NVidia CUDA 연산 지원 GPU와 MATLAB용 무료 오픈소스 `GPUmat` 툴박스 설치를 필요로 합니다.

- `GPUFFTDemo1`: 정적 이미지의 이미지 필터링을 위한 GPU 가속 2D-FFT를 시연합니다. 벤치마크 데모입니다.
- `GPUFFTMoviePlaybackDemo`: 실시간 재생 중인 동영상의 필터링에 GPU 가속 FFT를 사용합니다.
- `GPUFFTVideoCaptureDemo`: 라이브 비디오 피드의 필터링에 GPU 가속 FFT를 사용합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/GPGPUDemos/Contents.m`
