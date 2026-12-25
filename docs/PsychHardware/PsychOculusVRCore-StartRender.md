# PsychOculusVRCore('StartRender') — 렌더 사이클 시작 표시

- 원문: https://psychtoolbox.org/docs/PsychOculusVRCore-StartRender
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`[eyePoseL, eyePoseR, tracked, frameTiming] = PsychOculusVRCore('StartRender', oculusPtr);`

Oculus 장치 `oculusPtr`에서 머리 추적 3D 렌더 사이클이 새로 시작됐음을 표시해요.

- `eyePoseL`·`eyePoseR` — 왼쪽 눈과 오른쪽 눈 카메라의 위치와 방향을 정하는 벡터예요. 형식은 `[tx, ty, tz, rx, ry, rz, rw]`로, 3개 성분의 3D 위치 뒤에 4개 성분의 회전 쿼터니언이 와요.
- `tracked` — 추적 상태 플래그예요. 0은 현재 머리가 추적되지 않음, 1은 머리 방향 추적, 2는 머리 위치 추적(DK2 이후), 3은 머리 위치와 방향 추적(DK2 이후), 4는 카메라 포즈 추적, 7은 1+2+4로 카메라 포즈와 머리 위치·방향이 모두 추적되는 상태예요.
- `frameTiming` — 이 프레임의 예측 타이밍 정보 벡터예요. [1]은 지난 프레임 이후 시간(DeltaSeconds), [2]는 이 프레임 스캔아웃 시작(ThisFrameSeconds), [3]은 TimewarpPointSeconds, [4]는 NextFrameSeconds, [5]는 ScanoutMidpointSeconds, [6]과 [7]은 EyeScanoutSeconds[0]과 [1]이에요.

같이 보기: GetEyePose, EndFrameTiming
