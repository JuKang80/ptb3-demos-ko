# PsychRTBox('BoxSecs') — 박스 시간 기준 이벤트 가져오기

- 원문: https://psychtoolbox.org/docs/PsychRTBox (메인 페이지 하위 명령 설명)
- 확인 날짜: 2026-12-24
- 번역 범위: 핵심 발췌·설명 재구성 (메인 페이지 설명 기준, 단독 페이지 미확인)

`[boxtime, event] = PsychRTBox('BoxSecs', ...);`

'GetSecs'와 같은 선택 입력 인자를 받는 조회 명령의 변형으로, 타임스탬프를 GetSecs 시간으로 다시 맞추지 않고 박스 시계의 원본 시간으로 돌려줘요. 그 밖의 동작은 'GetSecs'와 같아요.

원문은 이 변형들을 한데 묶어 설명해요. 트리거 이벤트 기준 상대 시간으로 타임스탬프를 돌려주는 형태도 있는데, 어떤 이벤트가 트리거인지 지정하면 모든 이벤트의 타임스탬프가 그 트리거 이벤트 시간 기준 차이값으로 표현돼요. 어떤 이벤트든 트리거가 될 수 있고, 인자 형식은 'BoxSecs'와 같아요. 예를 들어 `PsychRTBox('serial', ...)`은 지난 조회 이후 처음 일어난 전자 입력 포트 트리거 신호 기준 상대 시간을, `PsychRTBox('light', ...)`은 포토다이오드 빛 펄스 기준 상대 시간을, `PsychRTBox('1')`은 1번 버튼 누름 기준 상대 시간을 돌려줘요.

[역주] 원문은 `'serial'` 예시를 "a electronic input port trigger signal"이라고 적었어요. 문법상 an이 맞는 자리이고, 'serial'이 전자 입력 포트 트리거를 가리키는지도 'SerialTrigger' 설명과 어긋나 보여 미확인으로 남겨요. 또 "occurence"는 occurrence의 오타예요.
