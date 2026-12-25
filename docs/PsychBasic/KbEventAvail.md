# KbEventAvail — 키보드 큐 이벤트 버퍼에 쌓인 이벤트 수

- 원문: https://psychtoolbox.org/docs/KbEventAvail
- 확인 날짜: 2026-12-25
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`navail = KbEventAvail([deviceIndex])`

키보드 큐의 이벤트 버퍼에 기록된 이벤트의 현재 개수를 반환 인자 `navail`로 돌려줘요. 기본으로는 기본 키보드 큐의 이벤트 버퍼를 확인하지만, `deviceIndex`를 지정하면 그 인덱스에 연결된 큐의 버퍼를 확인해요.

키보드 이벤트 버퍼는 키보드 큐가 모은 정보에 접근하는 또 다른 방식이에요. 이벤트 버퍼를 쓰려면 항상 먼저 KbQueueCreate()로 그 "부모 키보드 큐"를 만들고 KbQueueStart()를 호출해 키 이벤트 기록을 켜야 해요. 방법은 `help KbQueueCreate` 등을 보라고 안내해요.

같이 보기: KbQueueCreate, KbQueueStart, KbQueueStop, KbQueueCheck, KbQueueWait, KbQueueFlush, KbQueueRelease.

파일 위치는 `Psychtoolbox/PsychBasic/KbEventAvail.m`예요.
