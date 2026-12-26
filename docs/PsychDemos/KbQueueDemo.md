# KbQueueDemo — 키보드 큐 입력 데모

- 원문: https://psychtoolbox.org/docs/KbQueueDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`KbQueueDemo([deviceIndex])`

사용자가 키를 눌렀을 때를 감지하는 법을 보여 주는 PsychDemos 데모예요. 관련 함수는 KbQueueCheck, KbQueueWait, KbName, KbCheck, KbWait, GetChar, CharAvail예요.

KbQueueXXX 함수는 KbCheck, KbWait처럼 저수준이지만, GetChar/CharAvail처럼 큐를 써서 짧은 이벤트도 잡을 수 있어요. GetChar/CharAvail처럼 비동기로 쓸 수 있어, 큐가 이미 만들어져(KbQueueCreate) 시작돼(KbQueueStart) 있으면 코드가 현재 보고 있지 않아도 OS가 문자를 받아 둬요.

GetChar/CharAvail과 달리 KbQueueXXX 함수는 수정자 키만 단독으로 누른 것도 감지할 수 있어요. 또 키 입력 시각이 GetChar/CharAvail이나 KbCheck보다 정확해야 하고, 시간 기준은 GetChar/CharAvail과 달리 GetSecs가 반환하는 것과 같아요. 이 데모의 처음 네 가지 예제는 KbDemo.m의 예제와 대응해요.

파일 위치는 `Psychtoolbox/PsychDemos/KbQueueDemo.m`이에요.

[역주] 원문의 "asychronously"는 asynchronously의 오타로 보이고, "KbQueueCreate)"와 "KbQueueStart)"처럼 닫는 괄호가 중복된 표기도 있어요.
