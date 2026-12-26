# FORPCheck — FORP 버튼 눌림 확인

- 원문: https://psychtoolbox.org/docs/FORPCheck
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성 (기여자 연락처·작성 이력은 옮기지 않음)

FORP 장치(HH-5-CYL)의 버튼이 눌렸는지 확인해요.

호출 구문은 `[KeyPressed, EventTime] = FORPCheck()`예요. 눌린 버튼의 키 이름(KeyPressed)과 상태 확인 시각(EventTime)을 돌려줘요. 아무것도 안 눌렸으면 KeyPressed는 빈 문자열이고, EventTime은 GetSecs가 돌려주는 형식의 키 누름 확인 시각이에요.

원문은 FORPWait를 함께 보라고 안내해요. 장치를 하나씩 훑는 데 시간이 오래 걸릴 수 있어, 필요 없는 장치는 뽑아 두어 확인할 장치 수를 줄이라고 권해요. 원문은 이 대목을 "If would advise"라고 적어요.
[역주] I would advise의 오표기로 보여요.

파일 위치는 `Psychtoolbox/PsychHardware/FORP/FORPCheck.m`예요.
