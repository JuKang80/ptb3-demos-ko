# GPUFFTVideoCaptureDemo — GPGPU 2D-FFT 라이브 카메라 필터링 데모

> 📘 원문 번역본: [GPUFFTVideoCaptureDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/GPUFFTVideoCaptureDemo.md)

실시간 비디오 캡처(카메라) 영상에 `GPUmat` 기반 2D-FFT 저역 통과 필터링과 역 FFT를 적용해 화면에 표시합니다. `usegpu=0`을 주면 CPU의 일반 MATLAB/Octave FFT와 성능을 비교할 수 있습니다.

## 자주 쓰는 예시

```matlab
GPUFFTVideoCaptureDemo;                        % 기본 카메라 피드에 GPU 2D-FFT 필터링 적용
GPUFFTVideoCaptureDemo(1, 1, 15, [0 0 640 480], 1, 0); % 진폭 스펙트럼 표시, 0번 장치 지정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `usegpu` | `1`이면 GPU(`GPUmat`) FFT, `0`이면 CPU 일반 FFT 사용 | `1` |
| `showfft` | `1`이면 `usegpu=1` 모드에서 비디오 진폭 스펙트럼 표시 | `0` |
| `fwidth` | 주파수 공간 단위의 저역 통과 필터 커널 너비 | `11` |
| `roi` | 캡처·표시할 카메라 직사각형 영역(예: `[0 0 640 480]`) | 시스템/카메라 기본 영역 |
| `depth` | 색상 채널 처리 모드(`1`: 흑백 모노, `3`: 컬러) | `1` |
| `deviceId` | 비디오 캡처 장치 인덱스 | 시스템 기본 장치 |
| `cameraname` | 장치 선택용 이름 문자열(`deviceId`가 음수이고 플러그인이 지원할 때만 사용) | 없음 |

## 주의할 점

- CUDA 연산 가능 NVIDIA GPU(GeForce 계열), NVIDIA CUDA-5.0 SDK/런타임, 무료 오픈소스 `GPUmat` 툴박스가 필요합니다.
- 일부 카메라 드라이버는 특정 `roi` 해상도 설정에서 버그를 일으킬 수 있어 카메라 사양에 맞게 조정이 필요합니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/GPGPUDemos/GPUFFTVideoCaptureDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/GPUFFTVideoCaptureDemo](https://psychtoolbox.org/docs/GPUFFTVideoCaptureDemo) · 확인: 2026-12-26 · 관련: [GPGPUDemos](GPGPUDemos.md), [GPUFFTDemo1](GPUFFTDemo1.md), [GPUFFTMoviePlaybackDemo](GPUFFTMoviePlaybackDemo.md), [OpenVideoCapture](../Screen/OpenVideoCapture.md)</sub>
