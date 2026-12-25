# PsychVRHMD('GetStaticRenderParameters') — 정적 렌더 파라미터 조회

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[projL, projR, fovL, fovR] = PsychVRHMD('GetStaticRenderParameters', hmd [, clipNear=0.01][, clipFar=10000.0]);`

장면 렌더링용 가상 카메라의 내부 파라미터를 설정하는 데 필요한 값을 가져와요.

- `clipNear`: OpenGL 근거리 클리핑 평면(선택). 기본값은 0.01이에요.
- `clipFar`: OpenGL 원거리 클리핑 평면(선택). 기본값은 10000.0이에요.

반환값은 다음과 같아요.

- `projL`: 왼쪽 눈 렌더링용 4x4 OpenGL 투영 행렬이에요.
- `projR`: 오른쪽 눈 렌더링용 4x4 OpenGL 투영 행렬이에요. 일반적인 렌더링 시나리오에서는 projL과 projR이 보통 동일해요.
- `fovL`: 왼쪽 카메라 시야각 `[leftAngle, rightAngle, upAngle, downAngle]`이에요.
- `fovR`: 오른쪽 카메라 시야각 `[leftAngle, rightAngle, upAngle, downAngle]`이에요.

각도는 라디안 단위로 표현해요.
