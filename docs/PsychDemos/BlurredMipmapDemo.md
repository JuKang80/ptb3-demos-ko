# BlurredMipmapDemo — 적응형 밉매핑 실시간 영상 블러 데모

> 📘 원문 번역본: [BlurredMipmapDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/BlurredMipmapDemo.md)

GLSL 셰이더와 GPU 가속 OpenGL 밉매핑을 이용해 실시간 카메라 영상이나 동영상에서 마우스(모의 시선) 주변은 선명하게, 멀어질수록 점진적으로 흐리게 그리는 데모입니다.

## 자주 쓰는 예시

```matlab
BlurredMipmapDemo;                          % 기본 카메라 영상에 반경 25픽셀 중심와 블러 적용
BlurredMipmapDemo('sample.mov', 40);        % 동영상 파일에 반경 40픽셀 중심와 블러 적용
BlurredMipmapDemo(0, 25, 1);                % 내장 필터 대신 사용자 지정 셰이더 밉맵으로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceIndexOrMoviename` | 비디오 캡처 장치 인덱스 또는 동영상 파일 전체 경로 | `0` (기본 영상 소스 자동 선택) |
| `gazeRadius` | 커서(모의 시선) 위치에서 해상도가 떨어지는 감쇠 반경(픽셀, 작을수록 중심와 영역 축소) | `25` |
| `customMipmap` | `0`이 아니면 밉맵 다운샘플링에 GPU 내장 필터 대신 사용자 지정 셰이더 사용 | `0` |

## 주의할 점

- 최신 그래픽 하드웨어가 필요하며 구형 GPU에서는 동작하지 않습니다.
- 기본 OpenGL 밉매핑은 GPU·드라이버·OS에 따라 다운샘플링 저역 통과 필터(보통 박스 필터) 구현이 달라질 수 있으므로, 일관된 필터 특성이 필요하면 `customMipmap = 1` 옵션을 검토합니다.
- 실행 중 아무 키나 누르면 종료하며, 파일 위치는 `Psychtoolbox/PsychDemos/BlurredMipmapDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/BlurredMipmapDemo](https://psychtoolbox.org/docs/BlurredMipmapDemo) · 확인: 2026-12-26 · 관련: [BlurredVideoCaptureDemo](BlurredVideoCaptureDemo.md), [BubbleDemo](BubbleDemo.md), [VideoCaptureDemo](VideoCaptureDemo.md), [OpenVideoCapture](../Screen/OpenVideoCapture.md)</sub>
