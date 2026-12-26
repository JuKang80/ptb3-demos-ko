# PsychHID('KbQueueRelease') — 큐 자원 해제

- 원문: https://psychtoolbox.org/docs/PsychHID-KbQueueRelease
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
PsychHID('KbQueueRelease' [, deviceIndex])
```

PsychHID('KbQueueCreate')가 할당한 큐와 그 밖의 자원을 해제해요.

선택 인자 `deviceIndex`는 큐를 해제할 HID 입력 장치의 인덱스예요. 생략하면 기본 장치의 큐가 해제돼요.

## 같이 보기
KbQueueCreate, KbQueueStart, KbQueueStop, KbQueueCheck, KbQueueFlush
