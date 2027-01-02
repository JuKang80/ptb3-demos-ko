# BlurredVideoCaptureDemo — GPU 실시간 비디오 필터 데모

> 📘 원문 번역본: [BlurredVideoCaptureDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/BlurredVideoCaptureDemo.md)

연결된 기본 카메라의 실시간 영상 스트림에 GPU 하드웨어 가속 2D 컨볼루션 필터(블러·에지 검출 등)를 적용해 표시하는 데모입니다.

## 자주 쓰는 예시

```matlab
BlurredVideoCaptureDemo;           % 기본 카메라 영상에 11픽셀 가우시안 블러 적용
BlurredVideoCaptureDemo(4, 5);     % Sobel 연산자(커널 너비 5픽셀) 적용
BlurredVideoCaptureDemo(1, 21, 0); % 0번 캡처 장치에 21픽셀 가우시안 블러 적용
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `filtertype` | 필터 종류 (`0`: 없음, `1`: 가우시안 블러, `2`: Prewitt, `3`: Unsharp, `4`: Sobel, `5`: LoG) | `1` |
| `kwidth` | 2D 컨볼루션 커널 너비(픽셀) | `11` |
| `deviceIndex` | 비디오 캡처 장치 인덱스 | `0` (기본 장치 자동 선택) |

## 주의할 점

- 필터 커널 생성에 `fspecial()`을 사용하므로 MATLAB Image Processing Toolbox 또는 대응하는 Octave 패키지가 설치되어 있어야 합니다.
- 컨볼루션 연산은 CPU 대신 GPU에서 수행되어 높은 처리 속도를 내며, 아무 키나 누르면 데모가 종료됩니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/BlurredVideoCaptureDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/BlurredVideoCaptureDemo](https://psychtoolbox.org/docs/BlurredVideoCaptureDemo) · 확인: 2026-12-26 · 관련: [BlurredMipmapDemo](BlurredMipmapDemo.md), [VideoCaptureDemo](VideoCaptureDemo.md), [OpenVideoCapture](../Screen/OpenVideoCapture.md)</sub>
