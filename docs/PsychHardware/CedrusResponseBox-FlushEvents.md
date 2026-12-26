# CedrusResponseBox('FlushEvents') — 대기 이벤트 비우기와 현재 상태

- 원문: https://psychtoolbox.org/docs/CedrusResponseBox
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`[status = ] CedrusResponseBox('FlushEvents', handle)`

대기 중인 이벤트 큐를 비워요. 시행에서 반응 수집을 시작하기 전에 오래된 버튼 누름·뗌 이벤트를 치우는 용도예요.

선택 출력 `status`는 모든 버튼의 현재 상태(눌려 있는지)를 3행×8열 행렬로 반환해요. 1행은 최대 여덟 개 푸시버튼, 2행은 RJ-45 액세서리 커넥터의 TTL 라인, 3행은 VoiceKey 상태예요. 열 1~8은 버튼·TTL 라인·VoiceKey 입력 1~8에 대응해요. 타이밍은 신경 쓰지 않고 참가자가 버튼을 누르고 있는지만 확인할 때 유용해요.

[역주] 원문은 1행 매핑을 `CB-530` 기준으로 적는데, 문맥상 RB-530의 오기로 보여요. 매핑은 `[top ??? left middle right bottom]`이고 두 번째 항목은 대응 버튼이 없지만 스캐너 트리거 입력일 수 있다고 해요.
