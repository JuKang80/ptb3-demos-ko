# PsychPortAudioTimingTest — PsychPortAudio 소리 시작 타이밍 테스트

- 원문: https://psychtoolbox.org/docs/PsychPortAudioTimingTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
PsychPortAudioTimingTest([exactstart=1][, deviceid=-1][, latbias=0][, waitframes][, useDPixx=0][, triggerLevel=0.01][, reqlatencyclass=2])
```

PsychPortAudio 사운드 드라이버의 소리 시작 타이밍 신뢰도와 소리 시작 지연을 위한 테스트 스크립트예요. 드라이버를 낮은 지연과 높은 타이밍 정밀도로 설정한 뒤, 화면의 흑백 전환과 정확히 동기화해 삐 소리를 내려고 시도하는 시행을 열 번 실행해요.

쓰려면 측정 장비가 필요해요. CRT 디스플레이 왼쪽 위 모서리에 붙인 포토다이오드, 스피커에 붙인 마이크, 다이오드와 마이크 신호를 기록하고 재는 오실로그래프예요. 일부 파라미터는 조정이 필요할 수 있어요. 최상의 결과를 위해 'help InitializePsychSound'에 설명된 설정을 갖추라고 안내해요.

선택 파라미터는 이래요.

- `exactstart` — 0이면 즉시 시작해 절대 지연을 재고, 1이면 예약된 소리 시작의 정확도를 테스트해요(기본값).
- `deviceid` — -1이면 최적 장치를 자동 선택하고(기본값), 0 이상이면 지정한 출력 장치를 골라요. 장치 목록은 PsychPortAudio('GetDevices')를 보라고 안내해요.
- `latbias` — 하드웨어 고유의 지연 편향이에요. 측정으로 정해야 하며, 제공하면 PA가 이를 보정할 수 있어요. 단위는 초이고 기본값은 0이에요.
- `waitframes` — 삐 소리와 번쩍임을 내기 전에 기다리는 시간으로, 비디오 주사 간격 단위예요. 생략하면 보통 안전한 값이 기본값이에요.
- `useDPixx` — 1이면 DataPixx 장치로 시각 자극 시작 시점에 대한 실제 오디오 시작 시각을 자동 측정하고, 0이면 DataPixx를 쓰지 않아요(기본값).
- `triggerLevel` — DataPixx가 소리 시작을 감지할 소리 신호 진폭이에요. `exactstart`가 0이면 기본값은 최대 진폭의 1%인 0.01이고, 그렇지 않으면 보정으로 자동 감지해요. 설정에 따라 조정이 필요할 가능성이 커요. DataPixx가 측정한 오디오 시작 델타가 PsychPortAudio가 보고한 예상 델타보다 훨씬 낮거나 거의 0이면 `triggerLevel`이 너무 낮을 수 있으니, 신호와 잡음을 구별하는 데 도움이 되는지 약간 더 높은 임계값을 시도해 보라고 해요. 너무 높은 값은 스크립트를 멈추게 할 수 있어요. 실제로는 0.01에서 0.1 사이의 값이 좋은 결과를 낸다고 해요. `useDPixx` 플래그를 2로 설정하면 DataPixx가 캡처한 파형도 그려 `triggerLevel` 선택에 도움이 될 수 있어요.
- `reqlatencyclass` — reqlatencyclass 파라미터 설정을 덮어써요. 기본값으로는 낮은 지연·높은 타이밍 정밀도 모드를 위한 배타적 장치 접근인 reqlatencyclass = 2를 써요.

[역주] 원문은 오실로그래프를 oszillograph로 표기해요.
