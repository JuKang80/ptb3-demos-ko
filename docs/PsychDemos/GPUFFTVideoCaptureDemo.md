# GPUFFTVideoCaptureDemo — GPGPU 2D-FFT 라이브 비디오 필터링 데모

- 원문: https://psychtoolbox.org/docs/GPUFFTVideoCaptureDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문

GPGPU 컴퓨팅으로 2D-FFT 라이브 필터링을 하는 법을 보여 주는 데모예요.

무료 오픈소스(FOSS) GPUmat 툴박스로 비디오 캡처나 무비 재생에서 온 라이브 비디오 피드에 GPU 가속 2D FFT, 주파수 공간 필터링, 2D 역 FFT를 수행해요. GPUmat은 지원하는 NVidia GPU(GeForce 계열)에서 NVidia의 CUDA GPU 컴퓨팅 프레임워크를 쓸 수 있게 해요.

Psychtoolbox 부동소수점 텍스처(비디오 내용 포함)를 GPU에 저장·처리되는 GPUsingle 데이터형 행렬로 GPUmat에 효율적으로 넘기는 법을 보여 줘요. 이후 GPUmat의 fft 루틴으로 순방향·역방향 fft와 행렬 조작을 하고, 최종 이미지를 새 부동소수점 텍스처로 Psychtoolbox에 돌려줘 표시해요. 같은 단계를 비교용으로 Matlab/Octave의 일반 fft 루틴으로 CPU에서도 수행해요.

무료로 내려받을 수 있는 NVidia CUDA-5.0 SDK/런타임과 무료 오픈소스 GPUmat 툴박스, CUDA 계산 가능 NVidia 그래픽 카드가 필요해요.

사용법: `GPUFFTVideoCaptureDemo([usegpu=1][, showfft=0][, fwidth=11][, roi=[0 0 640 480]][, depth=1][, deviceId=0][, cameraname])`

파라미터:
- `usegpu`: 0이면 CPU에서 일반 Matlab/Octave fft를, 1이면 GPU에서 GPUmat을 써요.
- `showfft`: 1이면 usegpu=1 모드에서 비디오의 진폭 스펙트럼을 보여 줘요.
- `fwidth`: 주파수 공간 단위로 나타낸 저역 통과 필터 커널의 너비예요.
- `roi`: 표시할 카메라의 직사각형 부분 영역을 골라요. 기본값은 `[0 0 640 480]` 직사각형, 즉 640 x 480 픽셀 해상도 카메라의 전체 영역이에요. 일부 드라이버는 버그가 있어 모든 설정에서 잘 동작하지 않으므로 카메라에 따라 조정이 필요할 수 있어요.
- `depth`: 1이면 모노, 3이면 컬러 처리예요.
- `deviceId`: 비디오 캡처 장치의 장치 인덱스예요. 기본값은 시스템 기본 장치예요.
- `cameraname`: 비디오 캡처 장치 선택용 이름 문자열이에요. `deviceId`가 음수일 때만, 그리고 특정 비디오 캡처 플러그인에서만 반영돼요. 기본값은 없음(none)이에요.

파일 위치는 `Psychtoolbox/PsychDemos/GPGPUDemos/GPUFFTVideoCaptureDemo.m`이에요.

[역주] 원문의 "NVidia" 표기와 "(GeForce."처럼 닫는 괄호 없이 끊긴 문장, "ie." 표기, 소문자 "gpu's"·"fft"·"cpu" 표기는 원문 표기로 보여요. 정식 표기는 NVIDIA예요. 사용법의 deviceId 기본값은 0으로 적혀 있는데 파라미터 설명은 시스템 기본 장치라고 해, 0이 시스템 기본을 뜻하는지는 미확인이에요.
