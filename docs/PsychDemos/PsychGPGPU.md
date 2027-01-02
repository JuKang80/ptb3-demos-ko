# PsychGPGPU — GPGPU 컴퓨팅 지원 폴더

> 📘 원문 번역본: [PsychGPGPU — 원문 충실 번역](../../docs-full-ko/PsychDemos/PsychGPGPU.md)

자극 제시 중 병렬 연산을 GPU로 가속하기 위한 범용 그래픽 처리 장치(GPGPU) 지원 함수 폴더 개요(`Contents.m`)입니다. 직접 호출하는 함수가 아니며, CUDA/GPUmat과 OpenGL/Psychtoolbox 간 데이터 전송 도우미와 빌드 스크립트를 안내합니다.

## 자주 쓰는 예시

```matlab
help PsychGPGPU;        % GPGPU 지원 함수 및 요구 사항 확인
help GPUTypeFromToGL;   % CUDA/GPUmat과 OpenGL 간 데이터 전송 함수 확인
help GPGPUDemos;        % 관련 GPGPU 데모 목록 확인
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| *(함수 아님)* | GPGPU 지원 함수와 MEX 파일이 들어 있는 폴더 개요(`Contents.m`)로 직접 호출하는 함수가 아님 | — |

## 주의할 점

- Linux 또는 Windows의 **64비트 MATLAB**에서만 동작하며(32비트 MATLAB과 NVIDIA GPU 지원이 제거된 macOS는 미지원), OpenGL 3/4 지원 CUDA NVIDIA GPU(GeForce 8000 이상), CUDA SDK 5.0 이상([developer.nvidia.com/cuda-downloads](https://developer.nvidia.com/cuda-downloads)), MATLAB용 GPUmat 툴박스([sourceforge.net/projects/gpumat](https://sourceforge.net/projects/gpumat))가 필요합니다.
- 수록 항목은 `GPUTypeFromToGL`(CUDA/GPUmat–OpenGL 고속 데이터 전송), `memcpyCudaOpenGL.cpp`/`.mex*`(64비트 MEX), `makememcpyCudaOpenGL.m`(CUDA 5.0 빌드 스크립트)이며 데모는 `Psychtoolbox/PsychDemos/GPGPUDemos`에 있습니다.
- 파일 위치는 `Psychtoolbox/PsychGPGPU/Contents.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychGPGPU](https://psychtoolbox.org/docs/PsychGPGPU) · 확인: 2026-12-26 · 관련: [GPGPUDemos](GPGPUDemos.md), [GPUTypeFromToGL](GPUTypeFromToGL.md)</sub>
