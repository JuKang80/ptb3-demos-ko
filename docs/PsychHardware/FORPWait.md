# FORPWait — FORP 버튼 누름 대기

- 원문: https://psychtoolbox.org/docs/FORPWait
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성 (기여자 연락처·작성 이력은 옮기지 않음)

지정한 시간 동안 FORP 장치(HH-5-CYL에서 테스트됨)의 버튼이 눌리는지 확인하고, 버튼이 눌렸거나 지정한 시간이 지나면 돌아와요.

호출 구문은 `[KeyPressed, EventTime] = FORPWait([Seconds])`예요. Seconds는 버튼 누름을 확인할 최대 시간(초)이고, 안 주면 기본값으로 무한히 기다려요. 원문은 기본값을 "Default's to 'wait forever'"라고 적어요.
[역주] Defaults의 오표기로 보여요.

눌린 버튼의 키코드(KeyPressed)와 상태 확인 시각(EventTime)을 돌려줘요. 시간 안에 아무 키도 안 눌리면 KeyPressed는 빈 값이고, EventTime은 GetSecs가 돌려주는 형식의 키 누름 시각이에요.
[역주] FORPCheck 문서는 KeyPressed를 키 이름이라고 적는데, 이 문서는 키코드(KeyCode)라고 적어요. 실제 반환 형태가 어느 쪽인지는 미확인이에요.

원문 주의 사항으로는, Current Designs FORP 장치(HH-5-CYL)가 제조사·제품 값을 돌려주지 않아 PsychHID('Devices')가 돌려주는 VendorID로 장치를 가려냈고, 그 VendorID가 고유한 값인지는 작성자도 확실히 모른다고 해요. 또 GetReport를 다른 장치에 호출하기 전에 현재 장치의 콜백 핸들러를 ReceiveReportsStop으로 닫아야 했던 문제를 적어요. 원문은 이 대목을 "?bug?"와 "Callbackhandlers"로 적어요.
[역주] 버그인지 확신하지 못한 표기와 callback handlers의 붙여 쓰기로 보여요.

파일 위치는 `Psychtoolbox/PsychHardware/FORP/FORPWait.m`예요.
