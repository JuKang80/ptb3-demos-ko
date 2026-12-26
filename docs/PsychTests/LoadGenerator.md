# LoadGenerator — CPU 부하 생성

- 원문: https://psychtoolbox.org/docs/LoadGenerator
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
LoadGenerator([yieldmsecs=0])
```

빈 while 루프를 가능한 한 빨리 실행해 CPU 부하를 만들어요. PsychTests 목록 설명으로는 FlipTimingWithRTBoxPhotoDiodeTest와 함께 쓰는 용도예요.

0이 아닌 `yieldmsecs` 인자를 지정하면 부하를 줄일 수 있는데, 각 루프 반복에서 CPU를 `yieldmsecs`밀리초 동안 놓아주라고 함수에 알려주는 방식이에요. 이 함수는 절대 반환하지 않으므로 CTRL+C를 눌러 중단해야 해요.
