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

Psychtoolbox에서 GPGPU 컴퓨팅을 사용하는 데모 모음입니다.

이 데모들은 자극 제시 맥락에서 대규모 병렬 컴퓨팅 하드웨어(주로 현대 그래픽 처리 장치인 "GPU")를 범용 연산("GP", general purpose computation)에 활용하는 방법을 보여 줍니다.

현재 데모들을 실행하려면 NVidia CUDA 연산을 지원하는 GPU와 MATLAB용 무료 오픈소스 `GPUmat` 툴박스의 설치가 필요합니다.

- `GPUFFTDemo1`: 정적 이미지의 영상 필터링을 위한 GPU 가속 2D-FFT를 시연합니다. 이는 벤치마크 데모입니다.
- `GPUFFTMoviePlaybackDemo`: 실시간 재생 중인 동영상 필터링에 GPU 가속 FFT를 사용합니다.
- `GPUFFTVideoCaptureDemo`: 실시간 비디오 피드 필터링에 GPU 가속 FFT를 사용합니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/GPGPUDemos/Contents.m`
