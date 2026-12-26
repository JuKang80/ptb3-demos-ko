# CedrusResponseBox('GetButtons') — 다음 버튼 이벤트 가져오기

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`evt = CedrusResponseBox('GetButtons', handle)`

큐에 있는 다음 버튼 누름·뗌 이벤트를 반환해요. 버튼을 누르거나 떼거나 액세서리 커넥터 상태가 바뀔 때마다 박스가 이벤트 패킷을 보내고, 패킷에는 박스의 반응시간 타이머로 잰 발생 시각이 찍혀요. 대기 중인 이벤트가 없으면 빈 `evt`를 반환해요.

- `evt.raw`: 이벤트를 설명하는 원시 바이트. 디버깅용이에요.
- `evt.port`: 이벤트가 발생한 포트 번호. 푸시버튼·스캐너 트리거는 0, RJ-45 TTL 커넥터는 1, 음성키는 2예요.
- `evt.action`: 1은 버튼 누름·TTL 라인 high·음성 시작, 0은 버튼 뗌·TTL 라인 low·음성 종료예요.
- `evt.button`: 눌리거나 떼어진 버튼 번호(1~8) 또는 high/low로 바뀐 TTL 라인이에요.
- `evt.buttonID`: `top`·`left` 같은 버튼 이름 문자열이에요. RB-530에서만 의미가 있어요.
- `evt.rawtime`: 반응시간 타이머 마지막 리셋 이후의 초 단위 시각으로, ms 해상도예요. 항상 유효하지만 Psychtoolbox의 다른 타임스탬프와 직접 비교할 수는 없어요.

[역주] 원문의 `occured`, `onse`(voice onset)는 오타예요.
