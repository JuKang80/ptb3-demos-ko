# TouchQueueCreate — 원문 충실 번역

> 배지: `요약본` | `원문 번역본`
> 원문: https://psychtoolbox.org/docs/TouchQueueCreate
> 확인 날짜: 2026-12-31
> 번역 범위: 전문 (원문 요약·생략 없음)
> 저작권·출처: Psychtoolbox-3 공식 문서 원문 기반 (Psychtoolbox-3 팀, MIT)
> 요약본: [TouchQueueCreate — 터치 입력 이벤트 큐 생성](../../docs/PsychBasic/TouchQueueCreate.md)

---

##### > Psychtoolbox > PsychBasic

```matlab
TouchQueueCreate(windowHandle, deviceNumber [, numSlots=100000][, numValuators=auto][, keyList=all][, flags=0])
```

터치스크린, 태블릿, 터치 표면(touch surface), 터치패드 같은 터치 입력 장치로부터 터치 입력을 수신하기 위한 터치 큐를 생성합니다.

- `'windowHandle'`: 터치 입력을 수신할 `Screen()` 온스크린 창의 핸들입니다.
- `'deviceNumber'`: 터치 입력 장치의 핸들입니다. `GetTouchDeviceIndices()`를 사용하여 터치 장치를 열거할 수 있습니다.
- `'numSlots'`: 터치 이벤트를 저장하기 위한 입력 슬롯 수입니다. 큐에 `'numSlots'`개를 초과하는 이벤트가 쌓이지 않도록 충분히 자주 큐를 비워야 하며, 그렇지 않으면 큐가 새 이벤트 저장을 중단하고 정보를 누락하게 됩니다.
- `'numValuators'`: 이벤트당 저장할 선택적 터치 장치 속성의 개수입니다. 기본값은 해당 장치가 제공할 수 있는 값입니다.
- `'keyList'`: 터치 큐가 장치의 물리적 버튼(또는 가상 버튼)으로부터 버튼 입력도 함께 수신하는 데 사용되는 경우, 수락할 버튼 목록을 제공합니다. 자세한 설명은 `KbQueueCreate`를 참고합니다. 기본적으로 모든 버튼이 수락됩니다.
- `'flags'`: 선택적 플래그입니다. 기본값은 `0`이며 현재까지 터치 입력에서는 사용되지 않습니다.

큐가 생성되면 `TouchQueueStart()`로 터치 데이터 수집을 시작하고, `TouchQueueStop()`으로 중지하고, `TouchEventFlush()`로 비우고, `TouchEventAvail()`로 현재 대기 중인 이벤트 개수를 조회하며, `TouchEventGet()`으로 이벤트를 가져올 수 있습니다.

---

- 원문 파일 경로: `Psychtoolbox/PsychBasic/TouchQueueCreate.m`
