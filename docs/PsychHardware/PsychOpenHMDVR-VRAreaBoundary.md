# PsychOpenHMDVRCore('VRAreaBoundary') — VR 플레이 영역 경계

- 원문: https://psychtoolbox.org/docs/PsychOpenHMDVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[isVisible, playAreaBounds, OuterAreaBounds] = PsychOpenHMDVRCore('VRAreaBoundary', hmd [, requestVisible]);`

`hmd`의 VR 플레이 영역 경계 표시를 요청하고 현재 범위를 반환해요. 이 OpenHMD 드라이버는 VR 영역 경계를 실제로 지원하지 않으므로, 다른 드라이버에서 가디언 시스템이 설정되지 않았을 때 반환할 것과 호환되는 무동작(no-op) 결과를 반환해요.

입력 플래그 `requestVisible`은 조용히 무시돼요. 1이면 경계 영역 마커 표시를 요청하고, 0이면 요청하지 않아요.

- `isVisible` — VR 영역 경계의 현재 표시 상태예요. 항상 0("보이지 않음")이에요.
- `playAreaBounds` — 플레이 영역 경계를 정의하는 빈 행렬이에요. 빈 반환 인자는 이 드라이버에서 플레이 영역이 아직 정의되지 않았음을 뜻해요.
- `OuterAreaBounds` — 바깥 영역 경계를 `playAreaBounds`와 같은 방식으로 정의해요. 즉 항상 빈 행렬을 반환해요.

[역주] PsychOpenHMDVR 메인 페이지에 실린 하위 명령인데 호출 구문은 `PsychOpenHMDVRCore`로 적혀 있어요. 또 `OuterAreaBounds`만 첫 글자가 대문자예요.
