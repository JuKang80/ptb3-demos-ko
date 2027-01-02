# PsychGPGPU — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/PsychGPGPU
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [PsychGPGPU — GPGPU 컴퓨팅 지원 폴더](../../docs/PsychDemos/PsychGPGPU.md)

---

##### > Psychtoolbox > PsychGPGPU

`Psychtoolbox:PsychGPGPU`

범용 그래픽 처리 장치(General Purpose Graphics Processing Unit, GPGPU) 컴퓨팅 지원입니다.

이 폴더에는 자극 제시 맥락에서 연산 작업을 가속하기 위해 대규모 병렬 컴퓨팅 하드웨어(보통 최신 GPU)를 활용하는 함수들이 들어 있습니다. 컴퓨팅 하드웨어는 NVidia CUDA나 크로스 플랫폼·크로스 벤더 API인 OpenCL 같은 컴퓨팅 API를 통해 제어됩니다.

2013년 4월 기준의 현재 초기 구현은 64비트 MATLAB용 무료 오픈소스 `GPUmat` 툴킷과 결합된 CUDA 연산 지원 NVidia GPU만 지원합니다. GNU/Octave 및 기타 GPU와 컴퓨팅 툴킷(예: OpenCL 기반 시스템)에 대한 지원은 이후 릴리스에 추가될 예정입니다. 현재는 64비트 MATLAB만 지원합니다. 32비트 지원을 제공하는 것도 가능하지만 수요가 많지 않을 것으로 예상하므로 당분간 32비트 지원은 제공하지 않습니다.

### 요구 사항 (Requirements)

1. CUDA 연산 기능을 갖춘 NVidia GPU. GeForce-8000 시리즈 이상부터의 모든 OpenGL 3/4 지원 GPU가 해당합니다.
2. NVidia에서 무료로 다운로드할 수 있는 CUDA SDK Version 5.0 이상: [https://developer.nvidia.com/cuda-downloads](https://developer.nvidia.com/cuda-downloads)
3. SourceForge에서 제공하는 MATLAB용 무료 오픈소스 `GPUmat` 툴박스: [https://sourceforge.net/projects/gpumat](https://sourceforge.net/projects/gpumat)
4. Linux 또는 Windows용 64비트 버전 MATLAB. macOS는 Apple이 최신 운영체제에서 NVidia GPU 지원을 제거해 버렸기 때문에 지원되지 않습니다.

데모는 `Psychtoolbox/PsychDemos/GPGPUDemos` 폴더에서 찾을 수 있습니다.

### 이 폴더에 포함된 GPU 컴퓨팅 지원 함수 (This folder contains support functions for GPU computing)

- `GPUTypeFromToGL`: CUDA/`GPUmat` 데이터 타입과 OpenGL/Psychtoolbox 간에 데이터를 효율적으로 전송하는 보조 함수입니다.
- `memcpyCudaOpenGL.cpp`: `memcpyCudaOpenGL` MEX 파일의 소스 코드입니다.
- `makememcpyCudaOpenGL.m`: MATLAB 및 CUDA 5.0 SDK를 대상으로 MEX 파일을 빌드하는 빌드 스크립트입니다.
- `memcpyCudaOpenGL.mex*`: 64비트 MATLAB용 MEX 파일입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychGPGPU/Contents.m`
