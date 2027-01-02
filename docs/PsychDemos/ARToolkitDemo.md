# ARToolkitDemo — ARToolkit 3D 마커 추적 데모

> 📘 원문 번역본: [ARToolkitDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ARToolkitDemo.md)

실시간 카메라 영상에서 ARToolkit으로 마커의 강체 3D 위치·방향을 추적하고, OpenGL로 3D 물체를 겹쳐 시각화하는 최소 데모입니다.

## 자주 쓰는 예시

```matlab
ARToolkitDemo;    % 기본 설정(단일 마커 추적, multiMarker = 2)으로 실행
ARToolkitDemo(1); % 마커 가림에 강한 멀티(복합) 마커 추적 모드로 실행
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `multiMarker` | 추적할 마커 유형(`2`: 단일 마커, `1`: 멀티/복합 마커, `3`: 두 유형 동시 추적) | `2` |

## 주의할 점

- ARToolkit(`PsychCV` MEX의 ARToolkit 기능)은 GNU/Octave 환경에서만 지원되므로 MATLAB에서는 오류를 내며 실행되지 않습니다.
- `multiMarker = 1`은 단일 마커가 일부 가려져도 추적을 유지하는 복합 마커 모드이며, `3`은 두 유형을 동시에 추적하도록 설계되었으나 안정적으로 동작하지 않을 수 있습니다.
- 파일 위치는 `Psychtoolbox/PsychDemos/ARToolkitDemo.m`이며, MATLAB에서 마커 추적이 필요하면 `ApriltagsDemo`를 참고합니다.

---
<sub>출처: [psychtoolbox.org/docs/ARToolkitDemo](https://psychtoolbox.org/docs/ARToolkitDemo) · 확인: 2026-12-26 · 관련: [ApriltagsDemo](ApriltagsDemo.md), [PsychCV](../PsychBasic/PsychCV.md)</sub>
