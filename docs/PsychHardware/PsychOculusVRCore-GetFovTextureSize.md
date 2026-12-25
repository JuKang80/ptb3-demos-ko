# PsychOculusVRCore('GetFovTextureSize') — 권장 렌더버퍼 크기

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetFovTextureSize
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[width, height, fovPort] = PsychOculusVRCore('GetFovTextureSize', oculusPtr, eye [, fov=[HMDRecommended]][, pixelsPerDisplay=1]);`

Oculus 장치 `oculusPtr`의 클라이언트 렌더버퍼 권장 크기를 반환해요.

- `eye` — 크기를 제공할 눈으로, 0은 왼쪽, 1은 오른쪽이에요.
- `fov` — 시선 방향 기준 시야각(도 단위) 선택 인자로, `[leftdeg, rightdeg, updeg, downdeg]`예요. 생략하면 Oculus 런타임에 좋은 기본 시야각을 물어 그 값을 써요. 시야각은 현재 선택된 사용자의 Oculus 사용자 프로필 설정에 따라 달라질 수 있어요.
- `pixelsPerDisplay` — 왜곡 중심에서 렌더 타깃 픽셀 수와 디스플레이 픽셀 수의 비율이에요. 생략하면 기본값은 1.0이에요. 값을 낮추면 품질은 낮아지지만 성능은 좋아질 수 있어요.

반환값 `width`와 `height`는 프레임버퍼의 최소 권장 너비와 높이(픽셀)예요. `fovPort`는 width x height 계산에 최종 사용된 시야각(도 단위)이에요.

같이 보기: GetUndistortionParameters
