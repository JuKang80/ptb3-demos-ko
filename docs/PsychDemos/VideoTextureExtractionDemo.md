# VideoTextureExtractionDemo — ARToolkit 라이브 비디오 3D 추적 데모

> 📘 원문 번역본: [VideoTextureExtractionDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/VideoTextureExtractionDemo.md)

실시간 카메라 영상에서 ARToolkit으로 마커의 강체 3D 위치·방향을 검출하고 추적해 OpenGL로 3D 물체를 영상 위에 시각화하는 최소 데모입니다.

## 자주 쓰는 예시

```matlab
VideoTextureExtractionDemo;          % 기본 설정(단일 마커 추적, multiMarker = 2) 실행
VideoTextureExtractionDemo(0, 3, 1); % 가림에 강한 멀티(복합) 마커 추적 모드로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `lightson` | OpenGL 조명 사용 여부 | `0` |
| `objtype` | 시각화할 3D 물체 유형 | `3` |
| `multiMarker` | 마커 추적 모드(`2`: 단일 마커, `1`: 멀티/복합 마커, `3`: 두 유형 동시 추적) | `2` |

## 주의할 점

- `multiMarker = 1`은 단일 마커가 일부 가려져도 추적을 유지하는 복합 마커 모드이며, `3`(= `1 + 2`)은 두 유형을 동시에 추적하도록 설계되었으나 아직 안정적으로 동작하지 않을 수 있습니다.
- 공식 도움말 텍스트의 사용법 줄에는 `ARToolkitDemo`로 적혀 있으나 실제 함수 파일명은 `VideoTextureExtractionDemo`입니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/VideoTextureExtractionDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/VideoTextureExtractionDemo](https://psychtoolbox.org/docs/VideoTextureExtractionDemo) · 확인: 2026-12-26 · 관련: [ARToolkitDemo](ARToolkitDemo.md), [VideoCaptureDemo](VideoCaptureDemo.md), [OpenVideoCapture](../Screen/OpenVideoCapture.md)</sub>
