# PsychOpenXRCore('GetStaticRenderParameters') — 정적 렌더링 파라미터 반환

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-GetStaticRenderParameters
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[projL, projR, fovL, fovR] = PsychOpenXRCore('GetStaticRenderParameters', openxrPtr [, clipNear=0.01][, clipFar=10000.0]);`

현재 설정에서 OpenXR 장치 `openxrPtr`의 정적 렌더링 파라미터를 가져와요.

- `clipNear`: OpenGL용 선택적 근거리 클리핑 평면이에요. 기본값은 0.01이에요.
- `clipFar`: OpenGL용 선택적 원거리 클리핑 평면이에요. 기본값은 10000.0이에요.

## 반환 인자

- `projL`: 왼쪽 눈 렌더링용 4x4 OpenGL 투영 행렬이에요.
- `projR`: 오른쪽 눈 렌더링용 4x4 OpenGL 투영 행렬이에요. 일반적인 렌더링 상황에서는 projL과 projR이 보통 동일해요.
- `fovL`: 왼쪽 눈 렌더링의 시야각 [leftAngle, rightAngle, upAngle, downAngle]이에요.
- `fovR`: 오른쪽 눈 렌더링의 시야각 [leftAngle, rightAngle, upAngle, downAngle]이에요.

fovL과 fovR의 각도는 광축으로부터의 라디안 단위예요.
