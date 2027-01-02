# HoritaTitler('Open') — HORITA 시리얼 포트 연결 열기

HORITA SCT-50 비디오 자막기와 통신하기 위해 시리얼 포트를 초기화하고 연결을 엽니다.

## 자주 쓰는 예시

```matlab
portName = FindSerialPort([], 1, 1);
HoritaTitler('Open', portName, '02');
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `serialPort` | 시리얼 포트 장치 이름 문자열 | Windows `'COM4'`, macOS `'/dev/tty.KeySerial1'`, Linux `'/dev/ttyS0'` |
| `HORITAaddress` | 대상 HORITA 장치의 2자리 주소 문자열(`'00'`~`'99'`) | `'02'` |

## 주의할 점

- 다른 모든 `HoritaTitler` 제어 명령보다 먼저 호출해야 합니다.
- 시리얼 포트 이름을 모를 때는 `FindSerialPort()`로 연결된 포트를 자동 탐색할 수 있으며, 이전 연결이 남아 있으면 `HoritaTitler('DeleteSerial')`을 먼저 실행합니다.

---
<sub>출처: [psychtoolbox.org/docs/HoritaTitler](https://psychtoolbox.org/docs/HoritaTitler) · 확인: 2026-12-25 · 관련: [HoritaTitler](HoritaTitler.md), [HoritaTitler('Close')](HoritaTitler-Close.md), [HoritaTitler('DeleteSerial')](HoritaTitler-DeleteSerial.md), [HoritaTitler('SetAddress')](HoritaTitler-SetAddress.md), [FindSerialPort](FindSerialPort.md)</sub>
