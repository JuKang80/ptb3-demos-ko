# PsychPortAudio 시작하기 — 초기화와 장치 열기

- 원문: https://psychtoolbox.org/docs/InitializePsychSound , https://psychtoolbox.org/docs/PsychPortAudio-Open
- 확인 날짜: 2026-12-22
- 번역 범위: 핵심 발췌·설명 재구성

## InitializePsychSound
고정밀·저지연·다채널 재생과 녹음을 위한 PsychPortAudio 사운드 드라이버를 불러와요. 실험 스크립트 맨 앞에서 호출하세요.

- `reallyneedlowlatency`를 1로 주면 저지연을 강하게 밀어붙여요. 기본값은 0이에요.
- 한 세션 안의 중복 호출은 무시되고 첫 호출만 유효해요. 설정을 바꾸려면 `clear all`로 초기화해야 해요.
- macOS와 Linux에서는 초기화 후 저지연·최고 타이밍 정밀도로 바로 동작해요.

### Windows 주의
Windows 사운드 시스템은 MME, WDM/KS, WASAPI 세 가지가 있는데, 연구 수준 청각 자극에 쓸 수 있는 건 WDM/KS와 WASAPI뿐이에요. MME는 지연과 부정확성이 최대 500밀리초까지 갈 수 있어요. WASAPI는 Windows 10 온보드 사운드로 10밀리초까지, Windows 7에서는 20밀리초 안팎까지 가능하고 타이밍은 밀리초 수준으로 정확하다고 원문은 말해요. macOS·Linux가 보통 같거나 더 좋은 결과를 줘요.

## PsychPortAudio('Open')
```matlab
pahandle = PsychPortAudio('Open' [, deviceid] [, mode] [, reqlatencyclass] [, freq] [, channels] ...);
```
오디오 장치를 열고 초기화해 핸들을 돌려줘요. 대부분의 운영체제에서 물리 장치 하나는 세션당 한 번만 열 수 있어요. 같은 장치를 여러 번 열고 싶으면 slave 장치 방식을 보세요.

- `mode`: 기본값 1은 재생 전용이에요. 2는 캡처, 3은 동시 캡처·재생인데 하드웨어에 따라 불안정하고 심하면 충돌할 수 있어요.
- `reqlatencyclass`: 기본값 1은 신뢰성과 다른 앱과의 공존을 지키는 선에서 가장 낮은 지연을 노려요. 0은 지연을 신경 쓰지 않는 모드, 2는 장치를 완전히 장악해 다른 소리 앱이 실패할 수 있고, 3은 가장 공격적인 설정, 4는 가장 엄격한 요구를 못 맞추면 실패해요.
- `channels`: 기본값 2(스테레오)예요. 동시 재생·녹음이면 [출력 채널 수, 입력 채널 수] 벡터로 줄 수 있어요.
- `buffersize`·`suggestedLatency`: 작을수록 지연은 줄지만 시스템 부담과 오디오 끊김 위험이 커져요. 자동 조정이 실패할 때만 손대는 게 좋아요.
- `selectchannels`: 다채널 카드에서 쓸 물리 채널을 골라요. macOS와 Windows WASAPI 일부 구성에서만 지원되고, 안 되는 환경에서는 조용히 무시돼요. 이식성을 해치니 주의해서 쓰세요.
