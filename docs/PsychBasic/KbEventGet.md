# KbEventGet — 키보드 큐에서 가장 오래된 이벤트 꺼내기

- 원문: https://psychtoolbox.org/docs/KbEventGet
- 확인 날짜: 2026-12-25
- 번역 범위: 전문 (짧은 문서라 전체를 설명으로 재구성)

`[event, nremaining] = KbEventGet([deviceIndex][, maxWaitTimeSecs=0])`

대기 중인 가장 오래된 이벤트가 있으면 반환 인자 `event`로 돌려주고, 키보드 큐 이벤트 버퍼에 남은 기록 이벤트 수를 `nremaining`으로 돌려줘요. 기본으로는 기본 키보드 큐의 이벤트 버퍼를 확인하지만, `deviceIndex`를 지정하면 그 인덱스에 연결된 큐의 버퍼를 확인해요.

KbEventGet()은 이벤트가 최소 하나 나타날 때까지 최대 `maxWaitTimeSecs`초 기다렸다가 포기해요. 기본으로는 기다리지 않고, 호출 시점에 큐에 이벤트가 없으면 그냥 포기해요.

`event`는 사용 가능한 이벤트가 없으면 비어 있고, 있으면 키보드 이벤트 정보를 담은 구조체예요. 현재 반환되는 이벤트 구조체에는 다음 필드가 있어요.

- `Keycode`: 이 이벤트를 일으킨 키나 버튼의 KbCheck / KbName 방식 키코드예요.
- `Time`: 이벤트를 받은 GetSecs 시각이에요.
- `Pressed`: 키 눌림 이벤트면 1, 키 놓음 이벤트면 0이에요.
- `CookedKey`: 키코드를 GetChar() 방식 유니코드 문자 코드로 바꾼 값이에요. 키에 대응하는 문자가 없으면 0, 해당 이벤트의 매핑을 지원하지 않으면 -1이에요.

국제 키보드에 대한 참고: 독일 키보드처럼 배치가 다른 미국식 아닌 키보드에는 ö, ä, ü, ß 같은 독일 움라우트처럼 미국 키보드에 없는 키가 있을 수 있어요. 원문은 이 대목을 "german keyboards", "german umlauts"라고 적어요.

[역주] German의 소문자 표기예요.

이런 비ASCII 문자를 제대로 된 `CookedKey` 키코드로 바꾸는 방식은 키보드에 대한 운영체제의 언어 로케일 설정에 달려 있어요. 혼란이 생길 수 있고, Psychtoolbox가 선택된 키보드 배치를 잘못 감지하면 이런 키를 잘못된 문자 코드로 반환할 수도 있어요. 예를 들어 독일 키보드의 ö 키가 독일 배치를 미국 배치로 잘못 감지하면 ; 키로 매핑될 수 있어요. 원문은 이 대목도 "german layout", "US layout"이라고 적어요.

[역주] German의 소문자 표기예요.

이런 일이 생기면 운영체제 GUI 설정 도구에서 올바른 키보드 배치를 선택하고, `clear all`한 뒤 다시 시도하라고 해요. Linux/X11에서는 KDE와 GNOME 데스크톱 환경 등에서 GUI 도구로 선택한 설정이 항상 지켜지지 않는 것이 관찰됐고, 이 경우 터미널 명령줄 도구 `setxkbmap`을 쓰면 키에서 문자로의 변환에 올바른 키보드 배치를 강제할 수 있었다고 해요. 예를 들어 독일 키보드 배치를 고르려면 `setxkbmap -layout de`를 쓰고, 스크립트 안에서는 `system('setxkbmap -layout de');`로 호출할 수 있어요.

Psychtoolbox는 매핑된 키를 `CookedKey`에 double() 값으로 반환하는데, MS-Windows에서는 UTF-16, Linux와 macOS에서는 UTF-32 인코딩과 코드 범위로 유니코드 문자 코드를 인코딩해요. 이는 현재 MATLAB에서는 아주 잘 동작하지만, 버전 5.1 기준 현재 GNU/Octave는 유니코드를 제대로 다루지 못하고 UTF-8 인코딩 문자열만 제한적으로 다룰 수 있어요. 그래서 Octave를 쓰면 국제 키보드에서 제대로 된 `CookedKey` UTF-32 유니코드 문자를 받고 스크립트에서 double() 값을 조작할 수는 있지만, Octave 문자열 처리 함수를 쓰거나 disp()나 fprintf()로 이런 문자를 Octave 명령 창에 출력하면 잘못 동작할 가능성이 크다고 해요. 이는 현재 Octave의 설계 한계라 우회해야 해요.

키보드 이벤트 버퍼는 키보드 큐가 모은 정보에 접근하는 또 다른 방식이에요. 이벤트 버퍼를 쓰려면 항상 먼저 KbQueueCreate()로 그 "부모 키보드 큐"를 만들고 KbQueueStart()를 호출해 키 이벤트 기록을 켜야 해요. 방법은 `help KbQueueCreate` 등을 보라고 안내해요.

같이 보기: KbQueueCreate, KbQueueStart, KbQueueStop, KbQueueCheck, KbQueueWait, KbQueueFlush, KbQueueRelease.

파일 위치는 `Psychtoolbox/PsychBasic/KbEventGet.m`예요.
