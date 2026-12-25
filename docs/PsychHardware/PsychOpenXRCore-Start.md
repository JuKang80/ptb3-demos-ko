# PsychOpenXRCore('Start') — 사용자 스크립트 구동 머리 추적 시작

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-Start
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`PsychOpenXRCore('Start', openxrPtr);`

OpenXR 장치 `openxrPtr`에서 사용자 스크립트가 구동하는 머리 방향·위치 추적 동작을 시작해요.

드라이버는 사용자 스크립트가 머리 추적 함수를 적절히 호출하는 촘촘하고 빠른 애니메이션 루프를 돌려, 드라이버 내부 추적 상태 갱신을 구동하고 렌더링에 알려 준다고 가정해요. 너무 느리게 도는 사용자 스크립트 애니메이션 루프, 멈춘 애니메이션 루프, 또는 필요한 'GetTrackingState' 호출, 즉 PsychVRHMD('PrepareRender') 함수를 피하는 루프는 장치에 표시되는 이미지에 떨림(judder)과 끊김 같은 시각적 아티팩트를 일으킬 수 있어요.

[역주] 원문에 "ie."라고 적혀 있어요. "i.e."의 표기예요.

같이 보기: Stop, GetTrackingState
