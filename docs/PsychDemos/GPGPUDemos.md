# GPGPUDemos — GPGPU 컴퓨팅 데모 폴더

- 원문: https://psychtoolbox.org/docs/GPGPUDemos
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

Psychtoolbox와 함께 GPGPU 컴퓨팅을 사용하는 데모예요.

이 데모들은 자극 제시 맥락에서 범용 계산("GP")에 대규모 병렬 컴퓨팅 하드웨어, 주로 현대 그래픽 처리 장치("GPU")를 사용하는 방법을 보여 줘요.

현재 데모는 NVidia CUDA 계산 가능 GPU와 Matlab용 무료 오픈소스 GPUmat 툴박스 설치가 필요해요.

- GPUFFTDemo1: 정적 이미지 필터링을 위한 GPU 가속 2D-FFT를 보여 줘요. 벤치마크예요.
- GPUFFTMoviePlaybackDemo: 라이브 재생 무비 필터링에 GPU 가속 FFT를 써요.
- GPUFFTVideoCaptureDemo: 라이브 비디오 피드 필터링에 GPU 가속 FFT를 써요.

파일 위치는 `Psychtoolbox/PsychDemos/GPGPUDemos/Contents.m`이에요.

[역주] 원문의 "NVidia" 표기는 원문 표기로 보여요. 정식 표기는 NVIDIA예요.
