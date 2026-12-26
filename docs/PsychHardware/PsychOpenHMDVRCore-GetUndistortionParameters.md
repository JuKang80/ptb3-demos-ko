# PsychOpenHMDVRCore('GetUndistortionParameters') — 렌더링·왜곡 보정 파라미터 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVRCore-GetUndistortionParameters
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[width, height, hmdShiftx, hmdShifty, hmdShiftz, abberation, distortion, scrnHorSize, scrnVertSize] = PsychOpenHMDVRCore('GetUndistortionParameters', openhmdPtr, eye [, inputWidth][, inputHeight][, fov]);`

OpenHMD 장치 `openhmdPtr`의 렌더링과 왜곡 보정(undistortion)에 필요한 파라미터를 반환해요.

- `eye` — 데이터를 제공할 눈이에요. 0 = 왼쪽, 1 = 오른쪽이에요.
- `inputWidth` — 렌더링한 입력 이미지 버퍼의 너비(픽셀)예요.
- `inputHeight` — 렌더링한 입력 이미지 버퍼의 높이(픽셀)예요.
- `fov` — 선택적 시야각으로, 시선 방향 기준 도 단위 `[leftdeg, rightdeg, updeg, downdeg]`예요. `PsychOpenHMDVR('GetFovTextureSize')`가 반환한 `fovPort` 값을 넘길 수 있어요. 생략하면 해당 눈에 대해 마지막 `PsychOpenHMDVR('GetFovTextureSize')` 호출에서 설정된 값을 기본으로 써요.

[역주] 원문은 이 대목에서 상위 드라이버 이름인 `PsychOpenHMDVR`로 표기해요. 이 페이지의 함수 이름은 `PsychOpenHMDVRCore`예요.

### 반환 인자

- `[width, height]` — 클라이언트 렌더버퍼의 너비와 높이(픽셀)로, 넘긴 `inputWidth`·`inputHeight`와 같아요.
- `[hmdShiftx, hmdShifty, hmdShiftz]` — HmdToEyeViewOffset 3D 이동 벡터예요. 로컬 머리 기준 프레임의 원점, 즉 트래킹된 머리 위치에 대한 눈 광학 중심의 위치를 정해요.
- `abberation` — 광학 렌즈 색수차 보정 계수의 3성분 벡터예요.

[역주] 원문은 `abberation`으로 표기해요. 올바른 철자는 aberration(수차)이에요. 변수명이라 원문 그대로 뒀어요.

- `distortion` — 광학 렌즈 기하 왜곡 보정 계수의 4성분 벡터예요.
- `scrnHorSize` — 화면 가로 크기(미터)예요.
- `scrnVertSize` — 화면 세로 크기(미터)예요.

같이 보기: GetFovTextureSize
