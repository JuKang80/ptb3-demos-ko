# PsychHID('KbQueueCheck') — 키보드 큐 확인

- 원문: https://psychtoolbox.org/docs/PsychHID-KbQueueCheck
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (핵심 전부)

```matlab
[keyIsDown, firstKeyPressTimes, firstKeyReleaseTimes, lastKeyPressTimes, lastKeyReleaseTimes] = PsychHID('KbQueueCheck' [, deviceIndex])
```

장치가 만든 키보드나 버튼 이벤트를 큐에서 확인해요.

이 함수를 쓰려면 먼저 PsychHID('KbQueueCreate')를 호출해야 하고, 이벤트가 반환되려면 그다음에 PsychHID('KbQueueStart')도 호출해야 해요.

선택 인자 `deviceIndex`는 큐를 확인할 HID 입력 장치의 인덱스예요. 생략하면 기본 장치의 큐를 확인해요.

반환값 각각의 정확한 의미는 이 단독 페이지에 적혀 있지 않아 미확인이에요. 이름상 `keyIsDown`은 키 눌림 여부, 나머지는 첫/마지막 키 누름·뗌 시각으로 보이지만 원문으로 확인한 건 아니에요.

## 같이 보기
KbQueueCreate, KbQueueStart, KbQueueStop, KbQueueFlush, KbQueueRelease
