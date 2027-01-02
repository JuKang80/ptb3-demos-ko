# PsychRTBox('BoxSecs') — 박스 시계 기준 이벤트 조회

`PsychRTBox('GetSecs')`와 동일한 방식으로 이벤트를 조회하되, 호스트 `GetSecs` 시간으로 변환하지 않은 RTBox 내부 시계 원본 타임스탬프를 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
[boxTime, events] = PsychRTBox('BoxSecs', boxHandle, 0.1);
[relTime, events] = PsychRTBox('light', boxHandle, 0.1);  % 빛 트리거 기준 상대 시각
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `interTimeout` | 새 이벤트가 없을 때 대기할 간격(초) | `0.1` |
| `maxTimeout` | 전체 조회 대기 상한(초) | `interTimeout` |
| `maxItems` | 반환할 최대 이벤트 개수 | `inf` |

## 주의할 점

- `'BoxSecs'` 대신 `'light'`, `'serial'`, `'1'` 같은 트리거 이벤트 이름을 명령으로 전달하면 해당 첫 트리거 시점 기준 상대 타임스탬프를 반환합니다.
- 세션 동안 `BoxSecs` 원본 타임스탬프를 모아 두었다가 실험 종료 시 `PsychRTBox('BoxsecsToGetsecs')`로 변환하면 가장 높은 시계 매핑 정확도를 얻을 수 있습니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('GetSecs')](PsychRTBox-GetSecs.md), [PsychRTBox('BoxsecsToGetsecs')](PsychRTBox-BoxsecsToGetsecs.md)</sub>
