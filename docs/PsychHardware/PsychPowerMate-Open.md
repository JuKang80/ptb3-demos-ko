# PsychPowerMate('Open') — PowerMate 열기

- 원문: https://psychtoolbox.org/docs/PsychPowerMate
- 확인 날짜: 2026-12-25
- 번역 범위: 메인 페이지 하위 명령 설명 (단독 페이지 미확인)

`handle = PsychPowerMate('Open' [, deviceId][, historySize=10000])`

연결된 Griffin PowerMate를 열고 그 핸들을 돌려줘요.

선택 인자 `deviceId`는 연결된 여러 PowerMate 중 어느 것을 쓸지 선택해요. `PsychPowerMate('List')`가 가능한 모든 `deviceId` 목록을 돌려줘요. `deviceId`를 생략하면 처음 찾은 PowerMate를 열어요.

## Linux 전용

선택 인자 `historySize`는 노브 누름·움직임 기록 함수 'StartHistory'와 'GetHistory'가 배경에서 몇 개 이벤트까지 모을 수 있는지 정해요. 생략하면 기본값은 10000개 이벤트예요. 즉 노브 누름+뗌 5000회, 또는 약 104회전 분량을 배경에서 기록할 수 있고, 그 뒤에는 'GetHistory' 하위 함수로 기록 데이터를 가져가 내부 저장소를 비우거나, 내부 저장소가 가득 차 새 데이터 수집을 멈춰요.

합쳐서 10000개보다 많은 이벤트를 기록해야 하면 더 큰 `historySize`를 지정하세요. 버튼 누름이나 뗌 하나마다 이벤트 2개(누름 1개 + 뗌 1개)가 생기고, 노브를 1단위(약 3.8도) 돌릴 때마다 이벤트 1개가 생겨요.

[역주] 원문 호출 구문에는 닫는 괄호 뒤 세미콜론이 없어요. 다른 명령들과 달리 표기가 빠진 것으로 보여요.
