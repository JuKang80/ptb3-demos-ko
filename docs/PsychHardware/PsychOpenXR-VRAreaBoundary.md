# PsychOpenXR('VRAreaBoundary') — VR 플레이 영역 경계 조회

- 원문: https://psychtoolbox.org/docs/PsychOpenXR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[isVisible, playAreaBounds, OuterAreaBounds] = PsychOpenXR('VRAreaBoundary', hmd [, requestVisible]);`

`hmd`의 VR 플레이 영역 경계 시각화를 요청하고 현재 범위를 반환해요.

`requestVisible` 1 = 경계 영역 마커 표시 요청, 0 = 마커 표시를 요청하지 않음이에요. 이 파라미터는 받아들이지만 OpenXR에서는 무시돼요.

`isVisible`에는 VR 영역 경계의 현재 표시 상태를 반환해요. 이 드라이버는 거짓·보이지 않음을 뜻하는 0을 항상 반환해요.

`playAreaBounds`는 플레이 영역 경계를 정의하는 3xn 행렬이에요. 각 열은 3D 정의점 하나의 [x;y;z] 좌표를 나타내요. 연속된 점을 선분으로 연결하면 바닥에 투영된 경계가 정의돼요. 점은 시계 방향으로 나열돼요. 빈 반환 인자는 플레이 영역이 아직 정의되지 않았다는 뜻이에요. 이 드라이버는 경계를 알 수 없으면 빈 값을 반환해요. 그렇지 않으면 영역의 경계 직사각형을 반환하는데, 현재 확장되지 않은 OpenXR 런타임은 더 복잡한 경계가 아닌 직사각형만 반환할 수 있기 때문이에요.

`OuterAreaBounds`는 바깥 영역 경계를 `playAreaBounds`와 같은 방식으로 정의해요. 이 드라이버는 현재 `playAreaBounds`와 같은 값을 반환하는데, 현재 확장되지 않은 OpenXR이 그 정보만 지원하기 때문이에요.

[역주] 원문은 세 번째 반환값만 `OuterAreaBounds`로 첫 글자를 대문자로 적어요.
