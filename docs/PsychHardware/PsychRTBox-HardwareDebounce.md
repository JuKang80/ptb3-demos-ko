# PsychRTBox('HardwareDebounce') — 하드웨어 디바운서 스캔 횟수 설정

RTBox 펌웨어가 버튼 상태 변화를 유효 이벤트로 인정하기 위해 연속 유지되어야 하는 스캔 반복 횟수(`scanNum`)를 조회·설정하는 명령입니다.

## 자주 쓰는 예시

```matlab
oldScanNum = PsychRTBox('HardwareDebounce', boxHandle, 16);  % 약 1.072 ms 하드웨어 디바운스
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `scanNum` | 안정 상태 확인 스캔 횟수(`1`~`255`, 1회 약 67 µs, 기본 `16`=1.072 ms) | 현재 설정값만 조회 |

## 주의할 점

- 펌웨어 1.3 이하의 고정 0.3 ms 하드웨어 디바운서를 대체하는 상위 펌웨어 기능이며, 드라이버 수준 소프트웨어 디바운스는 `PsychRTBox('DebounceInterval')`로 제어합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('DebounceInterval')](PsychRTBox-DebounceInterval.md)</sub>
