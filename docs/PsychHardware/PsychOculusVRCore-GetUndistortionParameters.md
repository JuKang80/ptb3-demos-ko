# PsychOculusVRCore('GetUndistortionParameters') — 렌더링·왜곡 보정 파라미터

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-GetUndistortionParameters
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[width, height, viewPx, viewPy, viewPw, viewPh, pptax, pptay, hmdShiftx, hmdShifty, hmdShiftz, meshVertices, meshIndices, uvScaleX, uvScaleY, uvOffsetX, uvOffsetY] = PsychOculusVRCore('GetUndistortionParameters', oculusPtr, eye [, inputWidth][, inputHeight][, fov]);`

Oculus 장치 `oculusPtr`의 렌더링과 왜곡 보정(undistortion)에 필요한 파라미터를 반환해요.

- `eye` — 데이터를 제공할 눈으로, 0은 왼쪽, 1은 오른쪽이에요.
- `inputWidth`·`inputHeight` — 렌더링된 입력 이미지 버퍼의 너비와 높이(픽셀)예요.
- `fov` — 시선 방향 기준 시야각(도 단위) 선택 인자로, `[leftdeg, rightdeg, updeg, downdeg]`예요. PsychOculusVR('GetFovTextureSize')가 반환한 fovPort 값을 넘길 수 있어요. 생략하면 해당 눈에 대해 마지막 PsychOculusVR('GetFovTextureSize') 호출에서 설정된 값이 기본값이에요.

[역주] 원문은 이 대목에서 PsychOculusVRCore가 아니라 PsychOculusVR('GetFovTextureSize')라고 적었어요. 실제 호출 대상이 고수준 드라이버인지 미확인이에요.

반환값이에요.

- `[width, height]` — 클라이언트 렌더버퍼의 너비와 높이(픽셀)로, 제공한 inputWidth·inputHeight와 같아요.
- `[viewPx, viewPy, viewPw, viewPh]` — 렌더 뷰포트 `[x, y, w, h]`의 시작 위치와 너비·높이예요. 현재 드라이버 설계에서는 viewPx와 viewPy가 항상 0이고 viewPw와 viewPh가 width·height와 같아서 대부분 쓸모가 없다고 원문에 적혀 있어요.
- `[pptax, pptay]` — 디스플레이 중심에서 x 방향과 y 방향의 탄젠트 각도당 픽셀 수예요.

[역주] 원문은 "tangens"로 적었어요. tangent의 뜻으로 읽어 번역했어요.

- `[hmdShiftx, hmdShifty, hmdShiftz]` — HmdToEyeViewOffset 3D 이동 벡터예요. 로컬 머리 기준 프레임의 원점, 즉 추적된 머리 위치에 대한 눈 광학 중심의 위치를 정해요.
- `[meshVertices, meshIndices]` — 기하 왜곡 보정 삼각형 메시 정의를 담은 행렬이에요. meshIndices는 삼각형으로 메시를 만들 때 쓰는, 정점 메시 meshVertices에 대한 0 기반 인덱스 벡터예요. meshVertices는 메시 정점 수만큼의 열을 가진 행렬로, 각 열이 정점 하나를 인코딩하고 각 행이 정점 속성 하나를 인코딩해요. 형식 설명은 Oculus 개발자 매뉴얼을 보라고 안내해요.
- `[uvScaleX, uvScaleY, uvOffsetX, uvOffsetY]` — 정규화된 장치 좌표에서 텍스처 좌표의 스케일 인자와 오프셋이에요.

같이 보기: GetFovTextureSize
