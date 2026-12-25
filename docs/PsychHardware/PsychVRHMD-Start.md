# PsychVRHMD('Start') — HMD 실시간 동작 시작

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`PsychVRHMD('Start', hmd);`

HMD `hmd`의 실시간 동작을 시작해요. 예를 들어 헤드 트래킹을 시작해요.

빡빡한 트래킹·애니메이션 루프를 다시 돌리기 전에 호출하는 짝 명령이에요. 'Use2DViewsWhen3DStopped' 키워드를 쓴 경우, Stop 뒤에 쓰던 2D 뷰에서 정규 3D 투영 기하와 뷰로 돌아와요. 키워드를 생략한 OpenXR 런타임에서는 Stop 때 멀티스레딩으로 안정화하던 표시를 단일 스레드 동작으로 되돌릴 수 있어요.
