# Eyelink('WaitForModeReady') — 모드 전환 완료까지 대기

- 원문: https://psychtoolbox.org/docs/Eyelink-WaitForModeReady
- 확인 날짜: 2026-12-23
- 번역 범위: 전문 (짧은 문서라 핵심 전부)

```matlab
[result = ] Eyelink('WaitForModeReady', maxwait)
```

EyeLink 트래커에 모드 변경 명령을 준 뒤에는 모드 설정을 마치는 데 5~30밀리초가 추가로 필요할 수 있어요. 모드 변경 함수 뒤에 이 함수를 호출해 설정이 끝날 때까지 기다려요.

`maxwait`는 밀리초 단위이며, 모드가 바뀌기를 기다리는 최대 시간이에요. 반환값은 모드 전환이 끝나면 0이고, 아니면 아직 기다리는 중이라는 뜻이라 트래커 오류가 생긴 것으로 보라고 해요.
