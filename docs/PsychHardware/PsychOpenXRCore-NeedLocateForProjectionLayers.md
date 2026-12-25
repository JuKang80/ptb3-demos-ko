# PsychOpenXRCore('NeedLocateForProjectionLayers') — 프로젝션 레이어 추적 갱신 필요 여부 지정

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-NeedLocateForProjectionLayers
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`oldNeed = PsychOpenXRCore('NeedLocateForProjectionLayers', openxrPtr [, needLocate]);`

OpenXR 장치 `openxrPtr`에서 프로젝션 레이어를 추적으로 계속 갱신해야 하는지 지정해요. 현재 설정을 `oldNeed`로 반환하고, 선택적으로 새 설정을 `needLocate`로 지정할 수 있어요.

- 0 = 고품질 런타임에서는 계속 도는 추적 루프 없이도 프로젝션 레이어 배치가 안정적으로 고정돼요.
- 1 = 프로젝션 레이어에 계속 도는 루프가 필요하고, 그렇지 않으면 지터(jitter), 끊김, 잘못된 배치, 시간 초과 경고가 생겨요. 이 설정이 필요하면, 사용자 스크립트가 PsychOpenXRCore('GetTrackingState') 호출(보통 PsychVRHMD('PrepareRender')를 거쳐 암묵적으로 호출돼요)로 빠른 활성 추적을 하지 않을 때마다 멀티스레드 표시도 활성 상태여야 해요.

[역주] 원문에 "implicitely"라고 적혀 있어요. "implicitly"의 오타예요.

같이 보기: Start, Stop, GetTrackingState, PresenterThreadEnable
