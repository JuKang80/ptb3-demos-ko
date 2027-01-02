# PsychRTBox('Stop') — 이벤트 감지·보고 멈추기

RTBox의 버튼 및 트리거 이벤트 감지와 내부 버퍼 기록을 중단하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychRTBox('Stop', boxHandle);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |

## 주의할 점

- 보통 시행의 반응 수집 구간이 끝났을 때 호출하며, 다시 기록을 재개하려면 `PsychRTBox('Start', boxHandle)`을 호출합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-24 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('Start')](PsychRTBox-Start.md), [PsychRTBox('Clear')](PsychRTBox-Clear.md)</sub>
