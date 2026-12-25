# PsychRTBox('Verbosity') — 드라이버 출력 수준

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`oldverbose = PsychRTBox('Verbosity' [, handle], verbosity);`

드라이버의 출력 수준을 설정해요. 0은 조용히 하기, 1은 오류만 보고, 2는 경고도 보고, 3은 추가 상태 정보도 보고, 4는 무슨 일이 일어나는지 아주 자세히 말하기예요. 기본 설정은 3으로, 적당한 상태 출력을 보고해요. 이전 수준을 `oldverbose`로 돌려줘요.
