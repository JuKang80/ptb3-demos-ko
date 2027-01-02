# PsychRTBox('WaitButtonDown') — 지정 버튼이 눌릴 때까지 대기

지정한 RTBox 버튼 중 하나 이상이 눌릴 때까지 실행을 멈추고 대기한 뒤 버튼 상태(`buttonState`)를 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
buttonState = PsychRTBox('WaitButtonDown', boxHandle, {'1', '2'});
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `whichButtons` | 대기할 버튼 이름 셀 배열(예: `{'1', '2'}`) | 모든 버튼 검사 |

## 주의할 점

- 지정한 버튼 중 어느 하나라도 눌리면 즉시 반환하며, 타임스탬프가 필요한 정밀 반응시간 수집에는 `PsychRTBox('GetSecs')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('WaitButtonUp')](PsychRTBox-WaitButtonUp.md), [PsychRTBox('ButtonDown')](PsychRTBox-ButtonDown.md)</sub>
