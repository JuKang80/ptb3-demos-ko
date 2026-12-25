# PsychVRHMD('VRAreaBoundary') — VR 플레이 영역 경계 시각화 요청·범위 반환

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[isVisible, playAreaBounds, OuterAreaBounds] = PsychVRHMD('VRAreaBoundary', hmd [, requestVisible]);`

`hmd`의 VR 플레이 영역 경계 시각화를 요청하고 현재 범위를 반환해요. `requestVisible` 1은 경계 영역 마커 표시 요청, 0은 표시 요청 안 함이에요.

영역 경계 표시를 드라이버가 제어할 수 있는지는 사용 중인 VR 드라이버에 크게 좌우돼요. 대부분의 드라이버는 이 플래그를 무시해요. 특정 드라이버의 동작은 PsychOculusVR1 같은 드라이버별 도움말을 봐야 해요. 일부 드라이버나 하드웨어 구성은 VR 영역 경계를 전혀 지원하지 않아 빈 경계를 반환할 수 있어요.

`isVisible`에는 VR 영역 경계의 현재 표시 상태가 반환돼요. `playAreaBounds`는 플레이 영역 경계를 정의하는 3×n 행렬로, 각 열이 정의점 하나의 [x;y;z] 좌표예요. 연속된 점을 선분으로 이으면 바닥에 투영된 경계가 정의돼요. 점은 시계 방향으로 나열돼요. 빈 반환값은 플레이 영역이 아직 정의되지 않았다는 뜻이에요. `OuterAreaBounds`는 바깥 영역 경계를 같은 방식으로 정의해요.

[역주] 원문에 "behaviour"(영국식 표기)와 "clock-wise" 표기가 있어요.
