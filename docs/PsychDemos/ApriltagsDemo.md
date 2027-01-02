# ApriltagsDemo — AprilTag 마커 3D 추적 데모

> 📘 원문 번역본: [ApriltagsDemo — 원문 충실 번역](../../docs-full-ko/PsychDemos/ApriltagsDemo.md)

실시간 카메라 영상에서 `PsychCV` 내장 AprilTag 추적기로 기준 마커의 3D 위치·방향을 검출하고, OpenGL로 3D 물체를 겹쳐 시각화하는 최소 데모입니다.

## 자주 쓰는 예시

```matlab
ApriltagsDemo;                         % 기본 카메라, 회색조, 17mm tag16h5 마커 추적
ApriltagsDemo(0, 3, 0.05, 'tag36h11'); % 0번 카메라, RGB 컬러, 50mm tag36h11 마커 추적
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `camId` | 사용할 카메라 ID (`[]`이면 기본 카메라 선택) | `[]` |
| `colordepth` | 영상 캡처 색상 모드(`1`: 모노/회색조, `3`: RGB 컬러, `4`: RGBA 컬러) | `1` |
| `tagSize` | 3D 자세 추정에 필요한 AprilTag 한 변의 물리적 크기(미터 단위) | `0.017` |
| `tagFamily` | 검출할 AprilTag 패밀리 이름 문자열 | `'tag16h5'` |
| `targetMarkers` | 추적해 반환할 특정 마커 ID 목록 (`[]`이면 모든 마커 추적) | `[]` |

## 주의할 점

- 사용 환경에 맞춰 조정해야 할 카메라·추적 파라미터가 많아 모든 옵션을 인자로 받지 않으므로, 코드를 직접 열어 목적에 맞게 수정하는 출발점으로 사용합니다.
- 실행 중 아무 키나 누르면 데모가 종료되며, 파일 위치는 `Psychtoolbox/PsychDemos/ApriltagsDemo.m`입니다.

---
<sub>출처: [psychtoolbox.org/docs/ApriltagsDemo](https://psychtoolbox.org/docs/ApriltagsDemo) · 확인: 2026-12-26 · 관련: [ARToolkitDemo](ARToolkitDemo.md), [PsychCV](../PsychBasic/PsychCV.md)</sub>
