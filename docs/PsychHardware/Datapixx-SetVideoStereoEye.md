# Datapixx('SetVideoStereoEye') — VESA 스테레오 커넥터 눈 신호 수동 설정

- 원문: https://psychtoolbox.org/docs/Datapixx-SetVideoStereoEye
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('SetVideoStereoEye', eye(1=Left,0=Right));`

VESA 스테레오 커넥터가 왼쪽 눈 신호를 낼지 오른쪽 눈 신호를 낼지 수동으로 설정해요. `eye`가 1이면 왼쪽, 0이면 오른쪽이에요.

원문은 수동 제어가 꼭 필요할 때를 위해 이 함수가 있다고 하면서도, 스테레오 고글을 구동하는 훨씬 견고한 방법으로 `SetVideoVerticalStereo`를 보라고 안내해요.

같이 보기: `SetVideoVerticalStereo`, `GetVideoStatus`
