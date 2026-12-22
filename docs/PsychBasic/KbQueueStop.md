# KbQueueStop — 키보드 큐로 새 이벤트 전달 중단

- 원문: https://psychtoolbox.org/docs/KbQueueStop
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
KbQueueStop([deviceIndex])
```

지정한 장치의 새 키보드 이벤트를 큐로 전달하는 것을 멈춰요.

이미 큐에 들어간 이벤트 데이터는 지워지지 않으며 KbQueueCheck로 가져올 수 있어요.

[역주] KbQueueCreate 문서에서는 같은 인자를 `deviceNumber`로 표기해요. 이 페이지의 표기는 `deviceIndex`예요.

## 같이 보기
KbQueueCreate, KbQueueStart, KbQueueStop, KbQueueCheck, KbQueueWait, KbQueueFlush, KbQueueRelease
