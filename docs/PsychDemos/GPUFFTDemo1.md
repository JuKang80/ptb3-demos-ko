# GPUFFTDemo1 — GPGPU 2D-FFT 정적 이미지 필터링 데모

- 원문: https://psychtoolbox.org/docs/GPUFFTDemo1
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

사용법: `GPUFFTDemo1([fwidth=11])` — GPGPU 컴퓨팅으로 2D-FFT를 쓰는 법을 보여 주는 데모예요.

무료 오픈소스(FOSS) GPUmat 툴박스로, 좋아하는 토끼 이미지("our favourite bunnies")에 GPU 가속 2D FFT, 주파수 공간 필터링, 2D 역 FFT를 수행해요. GPUmat은 지원하는 NVidia GPU(GeForce 계열)에서 NVidia의 CUDA GPU 컴퓨팅 프레임워크를 쓸 수 있게 해요.

Psychtoolbox 부동소수점 텍스처(토끼 이미지 포함)를 GPU에 저장·처리되는 GPUsingle 데이터형 행렬로 GPUmat에 효율적으로 넘기는 법을 보여 줘요. 이후 GPUmat의 fft 루틴으로 순방향·역방향 fft와 행렬 조작을 하고, 최종 이미지를 새 부동소수점 텍스처로 Psychtoolbox에 돌려줘 표시해요. 같은 단계를 비교용으로 Matlab/Octave의 일반 fft 루틴으로 CPU에서도 수행해요.

무료로 내려받을 수 있는 NVidia CUDA-5.0 SDK/런타임과 무료 오픈소스 GPUmat 툴박스, CUDA 계산 가능 NVidia 그래픽 카드가 필요해요.

파라미터: `fwidth`는 주파수 공간 단위로 나타낸 저역 통과 필터 커널의 너비예요.

파일 위치는 `Psychtoolbox/PsychDemos/GPGPUDemos/GPUFFTDemo1.m`이에요.

[역주] 원문의 "NVidia" 표기와 "(GeForce."처럼 닫는 괄호 없이 끊긴 문장, 소문자 "gpu's"·"fft"·"cpu" 표기는 원문 표기로 보여요. 정식 표기는 NVIDIA예요.
