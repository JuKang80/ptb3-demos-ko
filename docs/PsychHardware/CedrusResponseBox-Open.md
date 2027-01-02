# CedrusResponseBox('Open') — Cedrus 반응 박스 시리얼 연결 열기

지정한 시리얼 포트에 연결된 Cedrus 반응 박스를 초기화하고, 이후 하위 명령에 전달할 장치 핸들을 반환하는 하위 명령입니다.

## 자주 쓰는 예시

```matlab
% OS별 포트 예시: Windows 'COM3', macOS '/dev/cu.usbserial-XXXXX', Linux '/dev/ttyUSB0'
boxHandle = CedrusResponseBox('Open', 'COM3');
devInfo = CedrusResponseBox('GetDeviceInfo', boxHandle);
CedrusResponseBox('Close', boxHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `port` | 반응 박스가 연결된 시리얼 포트 이름 문자열 | 필수 |
| `lowbaudrate` | `1`이면 전송 속도를 `56 kBaud`로 낮춤(`0`이면 `115200 Baud`) | `0` (`115200 Baud`) |

## 주의할 점

- 기본 `115200 Baud` 통신을 사용하려면 반응 박스 본체의 DIP 스위치가 모두 `down` 위치에 있어야 합니다.
- 내부적으로 `IOPort` 드라이버를 기본 사용하며 연결 시 왕복 지연 테스트를 자동으로 수행하므로, 실행 시간이 길어 실험 시작 시 한 번만 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/CedrusResponseBox](https://psychtoolbox.org/docs/CedrusResponseBox) · 확인: 2026-12-25 · 관련: [CedrusResponseBox](CedrusResponseBox.md), [CedrusResponseBox('Close')](CedrusResponseBox-Close.md), [CedrusResponseBox('CloseAll')](CedrusResponseBox-CloseAll.md), [IOPort](IOPort.md)</sub>
