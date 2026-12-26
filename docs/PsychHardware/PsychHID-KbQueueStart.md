# PsychHID('KbQueueStart') — 입력 이벤트 큐 시작

- 원문: https://psychtoolbox.org/docs/PsychHID-KbQueueStart
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
PsychHID('KbQueueStart' [, deviceIndex])
```

장치가 만드는 입력 이벤트 큐를 시작해요. 이 루틴 전에 PsychHID('KbQueueCreate')를 호출해야 해요.

선택 인자 `deviceIndex`는 큐를 시작할 HID 입력 장치의 인덱스예요. 생략하면 기본 장치의 큐가 시작돼요.

## 같이 보기
KbQueueCreate, KbQueueStop, KbQueueCheck, KbQueueFlush, KbQueueRelease
