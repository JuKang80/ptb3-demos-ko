# PsychOculusVR1('VRAreaBoundary') — VR 플레이 영역 경계 조회·표시 요청

- 원문: https://psychtoolbox.org/docs/PsychOculusVR1
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[isVisible, playAreaBounds, OuterAreaBounds] = PsychOculusVR1('VRAreaBoundary', hmd [, requestVisible]);`

`hmd`의 VR 플레이 영역 경계 표시를 요청하고 현재 범위를 반환해요. `requestVisible` 1은 경계 영역 마커 표시 요청, 0은 마커 표시를 요청하지 않음이에요. 외부 설정이 경계 표시를 요구하면 드라이버가 표시를 막을 수는 없어요. 다만 `requestVisible`을 0으로 설정해 자기 표시 요청은 취소할 수 있어요.

`isVisible`에는 VR 영역 경계의 현재 표시 상태를 반환해요. `playAreaBounds`는 플레이 영역 경계를 정의하는 3-by-n 행렬이에요. 각 열은 3D 정의점 하나의 [x;y;z] 좌표예요. 연속한 점을 선분으로 이으면 바닥에 투영한 경계가 정의돼요. 점은 시계 방향으로 나열돼요. 빈 반환값은 플레이 영역이 아직 정의되지 않았음을 뜻해요. `OuterAreaBounds`는 바깥 영역 경계를 `playAreaBounds`와 같은 방식으로 정의해요.

[역주] 원문에서 `OuterAreaBounds`만 첫 글자가 대문자예요.
