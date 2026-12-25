# PsychOculusVR1('TestVRBoundary') — 트래킹 장치와 VR 경계 충돌 검사

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[isTriggering, closestDistance, closestPointxyz, surfaceNormal] = PsychOculusVR1('TestVRBoundary', oculusPtr, trackedDeviceType, boundaryType);`

`hmd`에 연결된, 종류가 `trackedDeviceType`인 트래킹 장치가 `boundaryType` VR 영역 경계와 충돌하는지 반환해요. 의미 있는 결과를 얻으려면 요청한 장치가 온라인 상태여야 하고 경계가 제대로 설정돼 있어야 해요.

`trackedDeviceType`은 다음 상수들의 비트마스크(합)예요. `OVR.TrackedDevice_HMD`는 HMD 헤드셋 자체, `OVR.TrackedDevice_LTouch`는 왼쪽 터치 컨트롤러/왼손, `OVR.TrackedDevice_RTouch`는 오른쪽 터치 컨트롤러/오른손, `OVR.TrackedDevice_Touch`는 왼쪽·오른쪽 터치 컨트롤러 중 하나 또는 둘 다, `OVR.TrackedDevice_Object0`부터 `OVR.TrackedDevice_Object3`까지는 트래킹 객체 0~3, `OVR.TrackedDevice_All`은 연결된 모든 트래킹 장치예요. `boundaryType` 0은 플레이 영역, 1은 바깥 경계예요.

반환값 `isTriggering`은 충돌이 임박하면 1, 아니면 0이에요. `closestDistance`는 경계에서 가장 가까운 점까지의 거리, `closestPointxyz`는 경계에서 가장 가까운 점의 [x;y;z] 3D 위치, `surfaceNormal`은 가장 가까운 점의 [nx;ny;nz] 3D 표면 법선이에요.

[역주] 호출 구문 인자는 `oculusPtr`로 적혀 있지만 설명에서는 `hmd`라고 해요.
