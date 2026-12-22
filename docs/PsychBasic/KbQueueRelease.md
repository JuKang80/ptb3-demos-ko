# KbQueueRelease — 키보드 큐 자원 해제

- 원문: https://psychtoolbox.org/docs/KbQueueRelease
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
KbQueueRelease([deviceIndex])
```

큐 관련 자원을 해제해요. 한 번 부르면 다른 루틴을 쓰기 전에 KbQueueCreate를 다시 불러야 해요.

이 루틴은 정리 시점(예: `clear mex`를 부를 때)에 자동으로 불리며, 메모리를 할당된 채로 두고 추가 스레드를 불필요하게 돌리는 대가를 감수하면 생략할 수 있어요.

[역주] 원문은 "must be invoked before using any of the other routines" 뒤에 마침표가 없고, "can be omitted expense of keeping..."은 "at the expense of"에서 전치사가 빠진 표기예요. 의미는 위 번역과 같아요. 또 KbQueueCreate 문서에서는 같은 인자를 `deviceNumber`로 표기해요.

## 같이 보기
KbQueueCreate, KbQueueStart, KbQueueStop, KbQueueCheck, KbQueueWait, KbQueueFlush, KbQueueRelease
