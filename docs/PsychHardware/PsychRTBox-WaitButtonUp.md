# PsychRTBox('WaitButtonUp') — 지정 버튼이 모두 떼어질 때까지 대기

지정한 RTBox 버튼들이 모두 눌리지 않은 상태가 될 때까지 실행을 멈추고 대기하는 명령입니다.

## 자주 쓰는 예시

```matlab
PsychRTBox('WaitButtonUp', boxHandle);  % 모든 버튼에서 손을 뗄 때까지 대기
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `whichButtons` | 검사할 버튼 이름 셀 배열 | 모든 버튼 검사 |

## 주의할 점

- 이전 시행에서 버튼이 계속 눌려 있어 다음 시행 반응이 오인식되는 상황을 막기 위해 시행 사이에 호출하면 유용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('WaitButtonDown')](PsychRTBox-WaitButtonDown.md), [PsychRTBox('ButtonDown')](PsychRTBox-ButtonDown.md)</sub>
