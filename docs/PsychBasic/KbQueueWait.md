# KbQueueWait — 키보드 큐에서 키 입력 기다리기

- 원문: https://psychtoolbox.org/docs/KbQueueWait
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
secs = KbQueueWait([deviceIndex][, forWhat=0][, untilTime=inf])
```

아무 키나 눌릴 때까지 기다리고 그 눌린 시각을 반환해요. `forWhat`이 기다릴 이벤트 종류를 정해요(KbWait와 비슷해요).

- 0: 키가 눌리는 즉시 반환
- 1: 눌린 키가 하나도 없어지는 즉시 반환
- 2: 키 누름을 기다림. 진입 시 이미 눌린 키는 무시해요(모든 키 떼기 대기 → 키 누름 대기).
- 3: 2와 같지만 누른 뒤 키를 뗄 때까지 기다려요(모든 키 떼기 → 키 누름 → 모든 키 떼기).

`untilTime`을 주면 그 시각까지만 기다리고, 키보드에서 무슨 일이 있었든 없든 반환해요.

[역주] 원문은 이 대목에서 "KbWait will only wait"라고 적지만, 이 페이지의 함수는 KbQueueWait예요.

## KbQueueFlush 주의
- 바로 직전에 KbQueueFlush를 호출하지 마세요. 이전 이벤트를 지우면 진입 시 키가 눌려 있는지 판단할 수 없어서, 네 가지 forWhat 모드 모두에 영향을 줘요. 눌린 키가 없다고 가정하므로, 예를 들어 forWhat=1이면 flush 전부터 눌려 있던 키가 계속 눌려 있어도 즉시 반환해요.
- 예전에는 이 함수 전에 KbQueueFlush를 쓰는 것이 권장됐고 현재 함수는 그 사용법과 하위 호환을 유지해요. 그래도 기존 코드에서 앞선 KbQueueFlush 호출을 빼는 변경은 신중히 검토하고 테스트하세요(잘 되는 건 바꾸지 마세요).
- KbQueueCreate의 keyList 인자로 비활성화한 키에는 반응하지 않아요. KbQueueCheck를 반복 호출하는 구현이라, 전역 변수 ptb_kbcheck_disabledKeys에 든 키 코드에도 반응하지 않아요(DisableKeysForKbCheck 도움말 참고).

## 같이 보기
KbQueueCreate, KbQueueStart, KbQueueStop, KbQueueCheck, KbQueueWait, KbQueueFlush, KbQueueRelease
