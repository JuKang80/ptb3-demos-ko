# PsychVRHMD('SetFastResponse') — FastResponse 모드 조회·전환

- 원문: https://psychtoolbox.org/docs/PsychVRHMD
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지의 해당 하위 명령 설명 전부, 단독 페이지 존재는 미확인)

`oldSetting = PsychVRHMD('SetFastResponse', hmd [, enable]);`

'FastResponse' 모드의 이전 설정을 `oldSetting`으로 반환하고, `enable`을 0 또는 0보다 큰 값으로 지정하면 모드를 끄거나 켤 수 있어요. FastResponse를 쓰려면 세션 시작 시점에 요청해 활성화해야 해요. 드라이버가 HMD 시작 시 필요한 준비 작업을 해야 하기 때문이에요. 처음 활성화된 뒤에는 이 함수로 런타임에 설정을 전환할 수 있어요.

일부 드라이버는 `enable` 플래그 값에 따라 FastResponse의 서로 다른 전략을 구현할 수 있어요. 예를 들어 Oculus Rift 드라이버는 현재 1, 2, 3 세 가지 방법을 지원해요.

[역주] 원문에 "neccessary"(necessary) 오타가 있어요.
