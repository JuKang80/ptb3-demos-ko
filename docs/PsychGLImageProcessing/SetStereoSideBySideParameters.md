# SetStereoSideBySideParameters — 나란히(Side-by-Side) 스테레오 배치·배율 조정

> 📘 원문 번역본: [SetStereoSideBySideParameters — 원문 충실 번역](../../docs-full-ko/PsychGLImageProcessing/SetStereoSideBySideParameters.md)

스테레오 모드 `4`(비압축 좌우) 또는 `5`(교차 좌우)로 연 창의 좌안·우안 이미지 오프셋, 배율, 합성 셰이더 및 좌표 단위를 변경합니다.

## 자주 쓰는 예시

```matlab
% 좌우안 오프셋(창 너비 단위)과 배율 조정
SetStereoSideBySideParameters(win, [0, 0], [1, 1], [1, 0], [1, 1]);
% 절대 픽셀 단위로 좌우안 오프셋 지정
SetStereoSideBySideParameters(win, [10, 0], [1, 1], [970, 0], [1, 1], [], 'pixels');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `win` | 스테레오 모드 `4` 또는 `5`로 연 온스크린 창 핸들 | 생략 불가 |
| `leftOffset` | 좌안 프레임버퍼의 좌상단 `[x, y]` 오프셋 (`offsetUnit` 기준) | 내장 기본값 |
| `leftScale` | 좌안 이미지 `[sx, sy]` 배율 (예: `[1, 1]`은 원본 크기, `[0.75, 0.5]`는 가로 75%·세로 50%) | 내장 기본값 |
| `rightOffset` | 우안 프레임버퍼의 좌상단 `[x, y]` 오프셋 | 내장 기본값 |
| `rightScale` | 우안 이미지 `[sx, sy]` 배율 | 내장 기본값 |
| `shaders` | 기본 합성 셰이더를 대체할 GLSL 셰이더 핸들 2개 벡터 `[leftShader, rightShader]` | 기본 셰이더 유지 |
| `offsetUnit` | 오프셋 단위 (`'windowsizes'`: 창 너비·높이 배수, `'pixels'`: 프레임버퍼 픽셀) | `'windowsizes'` |

## 주의할 점

- `PsychImaging('OpenWindow', ...)`으로 스테레오 모드 `4` 또는 `5` 창을 연 뒤에 호출해야 합니다.
- `shaders`에 새 셰이더 쌍을 지정하면 기존에 사용하던 합성 셰이더는 삭제됩니다.
- `'pixels'` 단위는 Retina/HiDPI 스케일링이나 패널피터 적용 후의 프레임버퍼 픽셀 기준이며, `'GeometryCorrection'` 같은 기하 보정 작업이 함께 있으면 해석이 달라질 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/SetStereoSideBySideParameters](https://psychtoolbox.org/docs/SetStereoSideBySideParameters) · 확인: 2026-12-26 · 관련: [SetCompressedStereoSideBySideParameters](SetCompressedStereoSideBySideParameters.md), [ImagingStereoDemo](../PsychDemos/ImagingStereoDemo.md), [PsychImaging](../PsychImaging.md)</sub>
