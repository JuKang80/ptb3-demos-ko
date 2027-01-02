# GPUFFTVideoCaptureDemo — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/GPUFFTVideoCaptureDemo
> 확인 날짜: 2027-01-02
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [GPUFFTVideoCaptureDemo — GPGPU 2D-FFT 라이브 카메라 필터링 데모](../../docs/PsychDemos/GPUFFTVideoCaptureDemo.md)

---

##### > Psychtoolbox > PsychDemos > GPGPUDemos

`GPUFFTVideoCaptureDemo` — 2D-FFT를 통한 실시간 필터링에 GPGPU 컴퓨팅을 사용하는 방법을 시연합니다.

이 데모는 FOSS(무료 오픈소스) `GPUmat` 툴박스를 사용하여 비디오 캡처 또는 동영상 재생으로부터 들어오는 라이브 비디오 피드에 GPU 가속 2D FFT, 주파수 공간 필터링, 2D 역 FFT(inverse FFT)를 수행합니다. `GPUmat`은 지원되는 NVidia GPU(GeForce)에서 NVidia의 CUDA GPU 컴퓨팅 프레임워크를 사용할 수 있게 해 줍니다.

이 데모는 비디오 내용이 담긴 Psychtoolbox 부동소수점 텍스처(floating point texture)를 GPU에 저장·처리되는 `GPUsingle` 데이터 타입 행렬로 `GPUmat`에 효율적으로 전달하는 방법을 보여 줍니다. 그런 다음 `GPUmat`의 FFT 루틴을 사용해 순방향/역방향 FFT와 행렬 조작을 수행합니다. 마지막으로 최종 이미지를 표시할 수 있도록 새로운 부동소수점 텍스처 형태로 Psychtoolbox에 반환합니다. 비교 기준을 위해 CPU에서 MATLAB/Octave의 일반 FFT 루틴으로도 동일한 단계를 수행합니다.

무료로 다운로드할 수 있는 NVidia CUDA-5.0 SDK/Runtime, 무료 오픈소스 `GPUmat` 툴박스, 그리고 연산을 지원하는(compute capable) NVidia 그래픽 카드가 필요합니다.

### 사용법 (Usage)

```matlab
GPUFFTVideoCaptureDemo([usegpu=1][, showfft=0][, fwidth=11][, roi=[0 0 640 480]][, depth=1][, deviceId=0][, cameraname])
```

### 매개변수 (Parameters)

- `usegpu`: `0`이면 CPU에서 일반 MATLAB/Octave FFT를 사용하고, `1`이면 GPU에서 `GPUmat`을 사용합니다.
- `showfft`: `1`이면 `usegpu=1` 모드에서 비디오의 진폭 스펙트럼(amplitude spectrum)을 표시합니다.
- `fwidth`: 주파수 공간 단위(frequency space units)의 저역 통과 필터(low-pass filter) 커널 너비입니다.
- `roi`: 표시할 카메라의 직사각형 하위 영역을 선택합니다. 기본적으로 `[0 0 640 480]` 사각형, 즉 640 × 480 픽셀 해상도 카메라의 전체 영역을 선택합니다. 일부 드라이버에 버그가 있어 모든 설정에서 제대로 동작하지 않으므로 일부 카메라에서는 이 매개변수를 조정해야 할 수 있습니다.
- `depth`: `1`이면 단색(Mono), `3`이면 컬러(color) 처리를 수행합니다.
- `deviceId`: 비디오 캡처 장치의 장치 인덱스입니다. 기본값은 시스템 기본 장치입니다.
- `cameraname`: 비디오 캡처 장치를 선택하기 위한 이름 문자열입니다. `deviceId`가 음수일 때만, 그리고 일부 비디오 캡처 플러그인에서만 반영됩니다. 기본값은 없음입니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychDemos/GPGPUDemos/GPUFFTVideoCaptureDemo.m`
