# PsychHID('KbQueueStop') — 입력 이벤트 큐 수집 중단

- 원문: https://psychtoolbox.org/docs/PsychHID-KbQueueStop
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
PsychHID('KbQueueStop' [, deviceIndex])
```

큐가 입력 이벤트를 모으는 것을 멈춰요. 이 함수 전에 PsychHID('KbQueueCreate')를 호출해야 해요.

선택 인자 `deviceIndex`는 큐를 멈출 HID 입력 장치의 인덱스예요. 생략하면 기본 장치의 큐가 멈춰요.

## 같이 보기
KbQueueCreate, KbQueueStart, KbQueueCheck, KbQueueFlush, KbQueueRelease
