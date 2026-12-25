# PsychOculusVR('SetTimeWarp') — 타임워프 모드 설정

- 원문: https://psychtoolbox.org/docs/PsychOculusVR
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`oldSetting = PsychOculusVR('SetTimeWarp', hmd [, enable]);`

'TimeWarp' 모드의 이전 설정을 `oldSetting`으로 반환하고, 선택 인자 `enable`을 1 또는 0으로 주면 모드를 켜거나 꺼요. TimeWarp를 쓰려면 세션 시작 시점에 요청해 활성화해야 해요. 드라이버가 HMD 시작 시 필요한 준비 작업을 해야 하기 때문이에요. 처음에 활성화해 두면 이후에는 이 함수로 실행 중에 설정을 바꿀 수 있어요.

[역주] 원문에 "neccessary" 오타가 있어요.
