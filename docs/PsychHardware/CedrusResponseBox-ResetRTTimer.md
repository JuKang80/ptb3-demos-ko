# CedrusResponseBox('ResetRTTimer') — 반응시간 타이머 리셋

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`resetTime = CedrusResponseBox('ResetRTTimer', handle)`

박스의 반응시간 타이머를 0으로 리셋해요. 시간 측정이나 반응시간 측정에 `evt.ptbtime` 타임스탬프를 쓴다면 이 리셋은 neccessary하지 않아요. 다만 보정 없는 모드에서 `evt.rawtime` 값을 직접 쓴다면, 반응시간 측정의 0 기준점을 세우는 데 유용할 수 있어요. 하지만 리셋 명령을 보내는 통신 지연을 신뢰성 있게 잴 수 없어서, 소프트웨어로 촉발하는 이런 타이머 리셋이 가장 신뢰할 만한 방법은 아닐 수 있어요. 반환값 `resetTime`은 리셋이 수행된 시점에 대한 PTB의 최선의 추측으로, 본질적으로 리셋 명령을 보낸 시점의 `GetSecs()` 타임스탬프예요.

[역주] 원문의 "neccessary"는 necessary의 오타예요.

주의: 이 명령은 조회 전에 큐에 대기 중인 이벤트를 자동으로 전부 버려요.
