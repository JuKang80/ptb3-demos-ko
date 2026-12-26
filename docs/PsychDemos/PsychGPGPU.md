# PsychGPGPU — GPGPU 컴퓨팅 지원 폴더

- 원문: https://psychtoolbox.org/docs/PsychGPGPU
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

범용 그래픽 처리 장치(GPGPU) 컴퓨팅 지원 폴더예요.

자극 제시 맥락에서 계산 작업을 가속하려고 대규모 병렬 컴퓨팅 하드웨어, 주로 현대 GPU를 쓰는 함수들이 들어 있어요. 계산 하드웨어는 NVidia CUDA나 크로스플랫폼·크로스벤더 API인 OpenCL 같은 컴퓨팅 API로 제어해요.

2013년 4월 기준 현재 초기 구현은 64비트 Matlab용 무료 오픈소스 GPUmat 툴킷과 함께 CUDA 계산 가능 NVidia GPU만 지원해요. GNU/Octave와 OpenCL 기반 시스템 같은 다른 GPU·컴퓨팅 툴킷 지원은 이후 릴리스에서 이어질 예정이에요. 현재는 64비트 Matlab만 지원해요. 32비트 지원도 제공할 수는 있지만 수요가 많지 않을 것으로 봐 당분간 제공하지 않아요.

요구 사항:
1. CUDA 계산 능력을 갖춘 NVidia GPU. OpenGL 3/4 가능 GPU로, GeForce-8000 시리즈 이후예요.
2. NVidia에서 무료로 내려받을 수 있는 CUDA SDK 버전 5.0 이상: https://developer.nvidia.com/cuda-downloads
3. SourceForge의 Matlab용 무료 오픈소스 GPUmat 툴박스: http://sourceforge.net/projects/gpumat
4. Linux나 Windows용 64비트 Matlab. macOS는 Apple이 최근 운영체제에서 NVidia GPU 지원을 걷어내 지원하지 않아요. 원문은 이를 두고 "because why not, right?"라고 덧붙여요.

데모는 Psychtoolbox/PsychDemos/GPGPUDemos 폴더에서 찾을 수 있어요.

이 폴더에는 GPU 컴퓨팅 지원 함수가 들어 있어요:
- GPUTypeFromToGL: CUDA/GPUmat 데이터형과 OpenGL/Psychtoolbox 사이에서 데이터를 효율적으로 전송하는 도우미 함수예요.
- memcpyCudaOpenGL.cpp: memcpyCudaOpenGL mex 파일의 소스 코드예요.
- makememcpyCudaOpenGL.m: CUDA 5.0 SDK에 대해 mex 파일을 빌드하는 스크립트예요.
- memcpyCudaOpenGL.mex*: 64비트 Matlab용 mex 파일이에요.

파일 위치는 `Psychtoolbox/PsychGPGPU/Contents.m`이에요.

[역주] 원문의 "suppport" 오타와 "NVidia"·"api's"·"gpus" 표기는 원문 표기로 보여요. 정식 표기는 NVIDIA예요.
