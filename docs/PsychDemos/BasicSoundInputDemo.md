# BasicSoundInputDemo — PsychPortAudio 소리 캡처 기본 데모

- 원문: https://psychtoolbox.org/docs/BasicSoundInputDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`BasicSoundInputDemo([wavfilename][, voicetrigger=0][, maxsecs=inf][, device][, reqlatencyclass][, channels=2])`

PsychDemos 소속 데모로, Psychtoolbox 소리 드라이버 `PsychPortAudio()`로 오디오를 캡처·녹음하는 아주 기본적인 사용법을 보여 줘요. 기본 녹음 장치에서 소리를 캡처하는데, 선택적으로 진폭이 임계값을 넘을 때까지 기다렸다가 녹음을 시작할 수 있어요. 녹음이 끝나면 녹음한 소리를 기본 출력 장치로 재생하고, 캡처 중에는 파형 데이터를 Matlab 그림 창에 그려요.

이 데모는 일반 동작만 보여 주고 저지연 모드는 다루지 않아요. 저지연이 필요하면 `InitializePsychSound` 도움말을 꼼꼼히 읽거나 포럼에 문의하라고 안내해요.

- `wavfilename`: 녹음한 소리를 저장할 .wav 파일 이름이에요. 생략하면 파일시스템에 저장하지 않아요.
- `voicetrigger`: 0이 아닌 임계값으로 설정하면 소리 신호가 그 임계값을 넘을 때까지 기다렸다가 캡처를 시작해요.
- `maxsecs`: 캡처할 최대 초 수예요. 기본값은 무한이라 키를 누를 때까지 녹음해요.
- `device`: 쓸 오디오 카드의 장치 인덱스예요. 생략하면 자동 선택해요.
- `reqlatencyclass`: 오디오 캡처의 reqlatencyclass 파라미터를 덮어써요. 생략하면 저지연·고타이밍 정밀도를 위한 표준값 `[]`가 기본이에요.
- `channels`: 쓸 입력·출력 채널 수예요. 기본값은 2예요.

파일 위치는 `Psychtoolbox/PsychDemos/BasicSoundInputDemo.m`이에요.

[역주] 원문의 "played back vie the default output device"에서 vie는 via의 오타로 보여요. "Deviceindex"도 띄어쓰기가 빠져 있어요.
