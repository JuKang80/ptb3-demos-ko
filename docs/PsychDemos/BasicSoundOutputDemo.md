# BasicSoundOutputDemo — PsychPortAudio 소리 재생 기본 데모

- 원문: https://psychtoolbox.org/docs/BasicSoundOutputDemo
- 확인 날짜: 2026-12-26
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`BasicSoundOutputDemo([repetitions=0][, wavfilename][, device])`

PsychDemos 소속 데모로, Psychtoolbox 소리 출력 드라이버 `PsychPortAudio()`의 아주 기본적인 사용법을 보여 줘요. 원문은 `PsychPortAudio`가 옛 Psychtoolbox `SND()` 함수나 Matlab의 `sound()`, `soundsc()`, `wavplay()`, `audioplayer()` 같은 소리 출력 수단보다 낫고, 더 믿을 만하고 정확하다고 설명해요.

이 데모는 일반 동작만 보여 주고 저지연 모드는 다루지 않아요. 저지연이 필요하면 `InitializePsychSound` 도움말을 꼼꼼히 읽거나 포럼에 문의하라고 안내해요. 저지연 모드 테스트에서는 일부 사운드카드로 Linux·OSX·Windows에서 1밀리초 미만의 정확한 소리 시작 시점과 10밀리초 미만의 지연이 가능했다고 원문은 밝혀요.

- `repetitions`: 소리 반복 횟수예요. 0이면 키를 눌러 멈출 때까지 무한 반복하고, 1이면 한 번, 2이면 두 번 재생해요.
- `wavfilename`: 불러와 재생할 .wav 파일 이름이에요. 생략하면 Matlab에 들어 있는 handel.mat 파일을 써요.
- `device`: 쓸 사운드카드의 장치 인덱스예요.

데모는 소리 파일을 불러와 재생하고, 키 입력을 기다려 멈춘 뒤 종료해요. 파일 위치는 `Psychtoolbox/PsychDemos/BasicSoundOutputDemo.m`이에요.

[역주] 원문에는 "Other demos and tests ... do that. follow soon."처럼 문장이 끊긴 대목이 있어요. 앞 문맥상 저지연·고정밀 타이밍 출력용 데모와 테스트가 따로 있다는 뜻으로 읽히지만, 정확한 원래 문장은 미확인이에요.
