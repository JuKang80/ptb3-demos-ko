# Datapixx('DisableDoutButtonSchedules') — 버튼 스케줄 끄기

- 원문: https://psychtoolbox.org/docs/Datapixx-DisableDoutButtonSchedules
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (호출 구문과 설명 전부)

`Datapixx('DisableDoutButtonSchedules');`

원문 설명은 디지털 출력에서 디지털 입력으로의 내부 루프백을 끄는 명령이라고 적고 있어요. 그러면 디지털 입력에서 읽은 값이 db-25 커넥터의 실제 값을 보고하게 된다고 해요.
[역주] 이 설명은 명령 이름(버튼 스케줄 끄기)과 맞지 않고 루프백 끄기 설명으로 보여요. 원문 오류로 보이며, 실제 동작은 미확인이라 이름만으로 단정하지 않아요.

예제는 `DatapixxDin*Demo` 파일들을 보세요.

같이 보기: `EnableDoutButtonSchedules`, `GetDoutStatus`
