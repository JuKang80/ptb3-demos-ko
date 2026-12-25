# PsychOculusVR1('TestVRBoundaryPoint') — 3D 점과 VR 경계 충돌 검사

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[isTriggering, closestDistance, closestPointxyz, surfaceNormal] = PsychOculusVR1('TestVRBoundaryPoint', oculusPtr, pointxyz, boundaryType);`

3D 점 `pointxyz`가 장치 `hmd`의 `boundaryType` VR 영역 경계와 충돌하는지 반환해요. 의미 있는 결과를 얻으려면 경계가 제대로 설정돼 있어야 해요.

`pointxyz`는 [x,y,z] 3D 점 위치 벡터예요. `boundaryType` 0은 플레이 영역, 1은 바깥 경계예요. `isTriggering`은 `pointxyz`가 충돌 중이거나 가까우면 1, 아니면 0이에요. `closestDistance`는 경계에서 가장 가까운 점까지의 거리, `closestPointxyz`는 경계에서 가장 가까운 점의 [x;y;z] 3D 위치, `surfaceNormal`은 가장 가까운 점의 [nx;ny;nz] 3D 표면 법선이에요.

[역주] 호출 구문 인자는 `oculusPtr`로 적혀 있지만 설명에서는 `hmd`라고 해요.
