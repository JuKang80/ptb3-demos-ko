# PsychPowerMate — Griffin PowerMate USB 노브 드라이버

Griffin Technology PowerMate USB 회전 다이얼·버튼 장치의 연결, LED 밝기, 폴링, 대기 및 배경 기록(Linux)을 제어하는 드라이버 함수입니다.

## 자주 쓰는 예시

```matlab
handle = PsychPowerMate('Open');
[button, dialPos] = PsychPowerMate('Get', handle);
pressSecs = PsychPowerMate('WaitButton', handle, 1, GetSecs + 3);
PsychPowerMate('Close', handle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `subcommand` | `'List'`, `'Open'`, `'Close'`, `'SetBrightness'`, `'Get'`, `'WaitButton'`, `'WaitRotate'` 및 Linux 전용 `'StartHistory'`, `'StopHistory'`, `'GetHistory'`, `'GetHistorySize'` | 필수 |
| `handle` | `'Open'`이 반환한 PowerMate 장치 핸들(`'List'`, `'Open'` 제외) | 명령별 필수 |
| `varargin` | 각 하위 명령의 추가 인자(`deviceId`, `historySize`, `level`, `untilTime` 등) | 명령별 기본값 |

## 주의할 점

- USB 유선 모델만 지원하며 Bluetooth 모델은 지원하지 않습니다. 노브 1회전은 약 94클릭(클릭당 약 3.83도), 실제 샘플링 간격은 8 ms(최대 125 Hz)입니다.
- evdev X11 입력 드라이버 기반의 최신 Linux에서 가장 안정적이며, 사용 전 `50-evdev-powermate.conf`를 `/usr/share/X11/xorg.conf.d/`에 복사한 뒤 다시 로그인해야 합니다.
- Windows(최대 5회전)와 macOS(1회전 미만)는 내부 버퍼가 작고 타이밍·CPU 부하 특성이 불리하므로 위치 손실을 막으려면 `'Get'`을 자주 폴링해야 하며, Windows에서는 LED 밝기 설정이 동작하지 않습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychPowerMate](https://psychtoolbox.org/docs/PsychPowerMate) · 확인: 2026-12-23 · 관련: [PsychPowerMate('Open')](PsychPowerMate-Open.md), [PsychPowerMate('Get')](PsychPowerMate-Get.md), [PsychPowerMate('WaitButton')](PsychPowerMate-WaitButton.md), [PsychPowerMate('StartHistory')](PsychPowerMate-StartHistory.md), [PsychPowerMate('Close')](PsychPowerMate-Close.md)</sub>
