# GPUFFTVideoCaptureDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GPUFFTVideoCaptureDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GPUFFTVideoCaptureDemo — GPGPU 2D-FFT 라이브 카메라 필터링 데모](../../docs/PsychDemos/GPUFFTVideoCaptureDemo.md)

---

##### > Psychtoolbox > PsychDemos > GPGPUDemos

`GPUFFTVideoCaptureDemo` — 2D-FFT를 이용한 실시간 필터링에 GPGPU 컴퓨팅을 사용하는 방법을 시연합니다.

이 데모는 무료 오픈소스(FOSS) `GPUmat` 툴박스를 사용해 비디오 캡처 또는 동영상 재생으로부터 들어오는 실시간 비디오 피드에 GPU 가속 2D FFT, 주파수 공간 필터링, 2D 역 FFT를 수행합니다. `GPUmat`을 사용하면 지원되는 NVidia GPU(GeForce-8000 시리즈 이상, 즉 Direct3D-10 또는 OpenGL-3 지원 GPU)에서 NVidia의 CUDA GPU 컴퓨팅 프레임워크를 활용할 수 있습니다.

비디오 내용이 담긴 Psychtoolbox 부동소수점 텍스처(floating point texture)를 GPU에 저장·처리되는 `GPUsingle` 데이터 형식의 행렬로 `GPUmat`에 효율적으로 전달하는 방법을 보여 줍니다. 그런 다음 `GPUmat`의 FFT 루틴으로 정방향/역방향 FFT와 행렬 조작을 수행하고, 최종 이미지를 화면 표시용 새 부동소수점 텍스처로 Psychtoolbox에 반환합니다. 비교 기준을 위해 CPU에서 MATLAB/Octave의 일반 FFT 루틴으로 동일한 단계를 함께 수행합니다.

무료로 다운로드할 수 있는 NVidia CUDA-5.0 SDK/Runtime, 무료 오픈소스 `GPUmat` 툴박스, 그리고 CUDA 연산을 지원하는 NVidia 그래픽 카드가 필요합니다.

### 사용법 (Usage)

```matlab
GPUFFTVideoCaptureDemo([usegpu=1][, showfft=0][, fwidth=11][, roi=[0 0 640 480]][, depth=1][, deviceId=0][, cameraname])
```

### 매개변수 (Parameters)

- `usegpu`: `0`이면 CPU에서 일반 MATLAB/Octave FFT를 사용하고, `1`이면 GPU에서 `GPUmat`을 사용합니다. (기본값: `1`)
- `showfft`: `usegpu=1` 모드에서 `1`로 설정하면 비디오의 진폭 스펙트럼(amplitude spectrum)을 표시합니다. (기본값: `0`)
- `fwidth`: 주파수 공간 단위(frequency space units)로 지정하는 저역 통과 필터 커널(low-pass filter kernel)의 너비입니다. (기본값: `11`)
- `roi`: 카메라에서 표시할 사각형 부분 영역을 선택합니다. 기본값은 `[0 0 640 480]` 사각형, 즉 640 × 480 픽셀 해상도 카메라의 전체 영역입니다. 일부 드라이버에는 버그가 있어 모든 설정에서 제대로 동작하지 않을 수 있으므로 카메라에 따라 이 매개변수를 조정해야 할 수도 있습니다.
- `depth`: `1`은 흑백(Mono), `3`은 컬러(color) 처리를 지정합니다. (기본값: `1`)
- `deviceId`: 비디오 캡처 장치의 장치 인덱스입니다. 생략하면 시스템 기본값(`0`)을 사용합니다.
- `cameraname`: 비디오 캡처 장치를 선택하기 위한 이름 문자열입니다. 이 인자는 `deviceId`가 음수일 때, 그리고 일부 비디오 캡처 플러그인에서만 반영됩니다. 기본값은 지정 없음(none)입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/GPGPUDemos/GPUFFTVideoCaptureDemo.m`
