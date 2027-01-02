# PsychRTBox('Start') — 이벤트 감지·보고 시작

RTBox가 버튼 및 트리거 이벤트를 감지해 내부 이벤트 버퍼에 기록하도록 시작하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychRTBox('Start', boxHandle, 0);  % 박스 확인 응답까지 기다리며 기록 시작
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `dontwaitforstart` | `1`이면 박스의 시작 확인 응답을 기다리지 않고 즉시 반환 | `0` (확인 응답 대기, 최대 16~30 ms 소요) |

## 주의할 점

- `PsychRTBox('Open')` 직후에는 이미 이벤트 보고가 켜진 상태이며, 보통 시행의 반응 구간 시작 시점에 `'Start'` 또는 `'Clear'`를 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('Stop')](PsychRTBox-Stop.md), [PsychRTBox('Clear')](PsychRTBox-Clear.md)</sub>
