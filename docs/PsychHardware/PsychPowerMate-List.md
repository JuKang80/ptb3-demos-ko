# PsychPowerMate('List') — 연결된 PowerMate 목록

- 원문: https://psychtoolbox.org/docs/PsychPowerMate
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`deviceIds = PsychPowerMate('List');`

연결된 모든 PowerMate의 `deviceId` 목록을 돌려줘요. 이 목록의 항목을 'Open' 함수의 `deviceId` 매개변수로 넘겨 특정 PowerMate를 선택할 수 있어요.

PowerMate 자체는 일련번호 같은 식별 정보를 제공하지 않아서 컴퓨터가 서로 구별할 수 없어요. 그래서 이 함수가 돌려주는 `deviceIds`는 주어진 세션 안에서만 유효하다고 보장돼요. PowerMate를 뽑았다 다시 꽂으면 운영체제별 기준에 따라 할당된 id가 바뀔 수 있어요. MS-Windows에서는 PowerMate를 다른 USB 포트에 꽂아도 deviceId가 바뀌지 않아서, 이 함수가 장치 선택에 쓸모없을 수 있고 컴퓨터 하드웨어 셋업에 맞는 방법을 따로 찾아야 할 수 있어요. Linux에서는 고정된 USB 포트에 고정 id를 할당할 수 있어요. 방법은 도움말 끝의 기술 노트를 보세요. OSX에서는 deviceId가 고정된 USB 포트와 연결된 것으로 보이며, 숫자는 최소한 세션 안에서는 지속돼요.
