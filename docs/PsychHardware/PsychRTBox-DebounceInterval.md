# PsychRTBox('DebounceInterval') — 소프트웨어 버튼 디바운스 구간 설정

버튼 상태 변화 직후 발생하는 기계적 바운싱 중복 이벤트를 무시할 디바운스 구간(초)을 전체 또는 버튼 4개별로 조회·설정하는 명령입니다.

## 자주 쓰는 예시

```matlab
oldIntervals = PsychRTBox('DebounceInterval', boxHandle, 0.05);              % 전체 50 ms
oldIntervals = PsychRTBox('DebounceInterval', boxHandle, [0.1 0.1 0.1 0.1]); % 버튼별 지정
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `debounceSecs` | 디바운스 구간(초; 스칼라 또는 버튼 4개용 행 벡터, 기본 `0.050`초) | 현재 4원소 설정 벡터만 조회 |

## 주의할 점

- 디바운싱은 `PsychRTBox('ButtonDown')` 즉시 조회에는 적용되지 않습니다.
- 펌웨어 1.3 이하에는 해제할 수 없는 0.3 ms 하드웨어 디바운서가 있으며, 이후 펌웨어의 하드웨어 디바운스는 `PsychRTBox('HardwareDebounce')`로 별도 조정합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('HardwareDebounce')](PsychRTBox-HardwareDebounce.md), [PsychRTBox('ButtonDown')](PsychRTBox-ButtonDown.md)</sub>
