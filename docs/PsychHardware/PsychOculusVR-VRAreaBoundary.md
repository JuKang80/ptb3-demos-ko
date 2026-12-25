# PsychOculusVRCore('VRAreaBoundary') — VR 플레이 영역 경계

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`[isVisible, playAreaBounds, OuterAreaBounds] = PsychOculusVRCore('VRAreaBoundary', hmd [, requestVisible]);`

`hmd`의 VR 플레이 영역 경계 표시를 요청하고 현재 범위를 반환해요. 클래식 Oculus 드라이버는 VR 영역 경계를 실제로 지원하지 않아, 새 Oculus 드라이버에서 가디언 시스템이 설정되지 않았을 때(예: Oculus Touch 컨트롤러가 없는 하드웨어 구성) 반환할 것과 호환되는 무동작 결과를 반환해요. 입력 플래그 `requestVisible`은 조용히 무시돼요(1=경계 표시 요청, 0=요청 안 함). `isVisible`은 경계 표시 상태로 항상 0(보이지 않음)이고, `playAreaBounds`와 `OuterAreaBounds`는 경계가 정의되지 않았음을 뜻하는 빈 행렬이에요.

[역주] 호출 구문은 `PsychOculusVRCore`로 적혀 있고, 세 번째 반환값 이름만 `OuterAreaBounds`로 첫 글자가 대문자예요.
