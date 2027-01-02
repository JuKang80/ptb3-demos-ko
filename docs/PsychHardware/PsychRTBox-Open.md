# PsychRTBox('Open') — RTBox 장치 연결 열기

USB-Serial 포트로 연결된 RTBox를 검색해 연결을 열고 이후 모든 제어 명령에 사용할 핸들을 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
boxHandle = PsychRTBox('Open');                % 첫 발견 RTBox 열기 및 초기 동기화
boxHandle = PsychRTBox('Open', 'COM4', 0);     % 특정 포트 지정해 열기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceID` | 연결할 박스 이름 또는 USB-Serial 포트 이름 문자열 | 모든 USB-Serial 포트 스캔 후 첫 장치 연결 |
| `skipSync` | `1`이면 초기 시계 동기화를 생략하고 빠르게 열기 | `0` (초기 시계 동기화 수행) |

## 주의할 점

- RTBox를 한 대만 연결해 사용할 경우 이후 하위 명령에서 `handle`을 생략하거나 `[]`로 넘겨도 자동으로 해당 박스가 선택됩니다.
- 여러 대의 박스를 동시에 쓰거나 포트 스캔 시간을 줄이려면 `deviceID`를 명시합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('Close')](PsychRTBox-Close.md), [PsychRTBox('CloseAll')](PsychRTBox-CloseAll.md), [PsychRTBox('SyncClocks')](PsychRTBox-SyncClocks.md)</sub>
