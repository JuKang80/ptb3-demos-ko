# PsychPowerMate — Griffin PowerMate USB 노브 드라이버

- 원문: https://psychtoolbox.org/docs/PsychPowerMate
- 확인 날짜: 2026-12-23
- 번역 범위: 핵심 발췌·설명 재구성 (기술 배경 인용과 udev 기술 노트는 요약)

Griffin Technology PowerMate USB 노브용 드라이버예요. 블루투스 제품은 지원하지 않아요. 최신 Linux(Ubuntu 14.04.2 LTS 이후, Debian 8 이후 등, evdev X11 입력 드라이버 2.9.0 이후)에서 가장 잘 동작해요. macOS와 Windows 지원은 훨씬 제한적이라 신뢰도·CPU 부하·지연·타이밍 정확도가 나빠요. Linux에서는 기본으로 노브 104회전 분량을 내부 기록할 수 있지만 Windows는 최대 5회전, macOS는 한 회전도 못 기록할 수 있어서, 위치 데이터 손실을 막으려면 두 OS에서 'Get'을 자주 불러야 해요. Windows에서는 LED 밝기 설정이 동작하지 않아요.

Linux 설정: PowerMate 인식용 xorg 입력 설정 파일을 설치해야 해요. Psychtoolbox 작업 디렉터리에서 `sudo cp PsychHardware/50-evdev-powermate.conf /usr/share/X11/xorg.conf.d/`를 실행하고 로그아웃 후 다시 로그인해요.

기술 배경 요약: 노브 한 회전은 약 94클릭, 클릭당 약 3.8298도예요. 방향 전환 시 클릭 한두 개를 잃을 수 있어 회전 오차가 누적될 수 있어요. USB HID 디스크립터상 10ms 간격 샘플링을 원하지만 실제로는 8ms 간격, 최대 125Hz로 샘플링돼요.

## 명령

- `deviceIds = PsychPowerMate('List')` — 연결된 PowerMate들의 deviceId 목록을 돌려줘요. 장치 자체가 일련번호 같은 식별 정보를 주지 않아 id는 세션 안에서만 유효해요.
- `handle = PsychPowerMate('Open' [, deviceId][, historySize=10000])` — PowerMate를 열고 핸들을 돌려줘요. `deviceId` 생략 시 처음 찾은 장치를 열어요. Linux 전용 `historySize`는 배경 기록 이벤트 수로 기본 10000개(노브 누름+뗌 5000회 또는 약 104회전 분량)예요.
- `PsychPowerMate('Close', handle)` — 연 장치를 닫아요.
- `PsychPowerMate('SetBrightness', handle, level)` — LED 밝기를 0~255로 바꿔요. Linux에서는 현재 handle을 무시해요.
- `[button, dialPos] = PsychPowerMate('Get', handle)` — 버튼 상태(1 = 눌림, 0 = 뗌)와 다이얼 위치를 폴링해요. 노브에는 정해진 0 위치가 없어 한 방향으로 끝없이 돌릴 수 있고, 방향에 따라 dialPos가 늘거나 줄어요.
- `secs = PsychPowerMate('WaitButton', handle [, waitforbuttonpress=1][, untilTime=inf])` — 버튼 누름(또는 `waitforbuttonpress=0`이면 뗌)을 기다려 GetSecs 시간을 돌려줘요. `untilTime`이 없으면 무한정 기다려요.
- `secs = PsychPowerMate('WaitRotate', handle [, untilTime=inf])` — 노브 회전을 기다려 GetSecs 시간을 돌려줘요.

## Linux 전용 명령

- `PsychPowerMate('StartHistory', handle [, clearHistory=0])` — 노브 누름·움직임 기록을 배경에서 시작해요. `clearHistory=1`이면 기존 기록을 지우고 시작해요.
- `PsychPowerMate('StopHistory', handle)` — 기록을 멈춰요.
- `history = PsychPowerMate('GetHistory', handle)` — 기록을 4×n 행렬로 가져와요. 행은 순서대로 노브 위치, 버튼 상태(0/1), GetSecs 타임스탬프, 이벤트 종류(0 = 누름/뗌, 1 = 움직임)예요.
- `numItems = PsychPowerMate('GetHistorySize', handle)` — 현재 기록된 항목 수를 돌려줘요.

[역주] 원문 끝 기술 노트는 udev 규칙으로 USB 버스 위치를 /dev/input/powermateXX 심볼릭 링크에 대응시키는 방법을 외부 포럼 스레드로 안내해요. 링크 유효성은 미확인으로 남겨요.
