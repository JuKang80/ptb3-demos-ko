# PsychOpenXRCore('Stop') — 사용자 스크립트 구동 머리 추적 중지

- 원문: https://psychtoolbox.org/docs/PsychOpenXRCore-Stop
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`PsychOpenXRCore('Stop', openxrPtr);`

OpenXR 장치 `openxrPtr`에서 사용자 스크립트가 구동하는 머리 방향·위치 추적 동작을 중지해요.

이는 사용자 스크립트의 애니메이션 루프가 멈췄거나 곧 멈출 예정이고, 낮은 프레임률로 돌거나, 'GetTrackingState' 호출, 즉 PsychVRHMD('PrepareRender')를 피한다는 신호예요. 즉 스크립트가 추적되는 3D 콘텐츠를 제대로 표시하기 위해 필요한 처리를 맡지 않아요. 드라이버는 이 경우, 사용하는 하드웨어와 OpenXR·운영체제 소프트웨어 구성이 허용한다면, 장치 디스플레이에 안정적인 화면을 제공하기 위해 필요한 단계를 스스로 맡으려고 해요. 결과는 달라질 수 있어요.

[역주] 원문에 "ie."라고 적혀 있어요. "i.e."의 표기예요. 또 "user-scripts"에는 소유격 아포스트로피가 빠져 있어요.

같이 보기: Start, GetTrackingState
