# PsychPortAudioDataPixxTimingTest — DataPixx로 PsychPortAudio 타이밍 테스트

- 원문: https://psychtoolbox.org/docs/PsychPortAudioDataPixxTimingTest
- 확인 날짜: 2026-12-25
- 번역 범위: 핵심 발췌·설명 재구성

```matlab
PsychPortAudioDataPixxTimingTest([waitTime = 1][, exactstart=1][, deviceid=-1][, latbias=0][, triggerLevel=0.01][, reqlatencyclass=2])
```

PsychPortAudio 사운드 드라이버의 소리 시작 타이밍 신뢰도와 소리 시작 지연을 위한 테스트 스크립트예요. 드라이버를 낮은 지연과 높은 타이밍 정밀도로 설정한 뒤, 화면의 흑백 전환과 정확히 동기화해 삐 소리를 내려고 시도하는 시행을 열 번 실행해요.

쓰려면 측정 장비가 필요해요. USB 연결 케이블로 컴퓨터에 연결한 VPixx technologies의 DataPixx 장치와, 소리 데이터를 전송하기 위해 사운드 카드의 라인 출력 잭과 DataPixx의 라인 입력 잭을 연결한 케이블이에요. DataPixx는 PsychPortAudio와 사운드 카드의 오디오 출력을 받아 타임스탬프를 찍고, 계산한 타이밍 데이터를 USB로 컴퓨터에 보내요. 일부 파라미터, 특히 `triggerLevel` 파라미터는 조정이 필요할 수 있어요.

선택 파라미터는 이래요.

- `waitTime` — 소리를 재생하기 전에 기다리는 시간(초)이에요. 생략하면 기본값은 1초예요.
- `exactstart` — 0이면 즉시 시작해 절대 지연을 재고, 1이면 예약된 소리 시작의 정확도를 테스트해요(기본값).
- `deviceid` — -1이면 최적 장치를 자동 선택하고(기본값), 0 이상이면 지정한 출력 장치를 골라요. 장치 목록은 PsychPortAudio('GetDevices')를 보라고 안내해요.
- `latbias` — 하드웨어 고유의 지연 편향이에요. 측정으로 정해야 하며, 제공하면 PA가 이를 보정할 수 있어요. 단위는 초이고 기본값은 0이에요.
- `triggerLevel` — DataPixx가 소리 시작을 감지할 소리 신호 진폭이에요. `exactstart`가 0이면 기본값은 최대 진폭의 1%인 0.01이고, 그렇지 않으면 보정으로 자동 감지해요. 설정에 따라 조정이 필요할 수 있어요.
- `reqlatencyclass` — reqlatencyclass 파라미터 설정을 덮어써요. 기본값으로는 낮은 지연·높은 타이밍 정밀도 모드를 위한 배타적 장치 접근인 reqlatencyclass = 2를 써요.
