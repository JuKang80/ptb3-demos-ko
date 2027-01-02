# PsychRTBox('ButtonDown') — 현재 버튼 상태 즉시 조회

RTBox의 전체 또는 지정한 응답 버튼의 현재 눌림 상태를 디바운스 없이 즉시 조회해 논리 벡터(`1`=눌림, `0`=뗌)로 반환하는 명령입니다.

## 자주 쓰는 예시

```matlab
buttonState = PsychRTBox('ButtonDown', boxHandle, {'1', '4'});
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `handle` | RTBox 장치 핸들 | 열린 단일 박스 사용 |
| `whichButtons` | 검사할 버튼 이름 셀 배열(예: `{'1', '4'}`) | 모든 버튼 검사 |

## 주의할 점

- 소프트웨어 디바운싱이 적용되지 않고 타임스탬프도 제공하지 않으며, USB 버스 특성상 실제 상태보다 최대 16~21 ms 지연된 값일 수 있습니다.
- 정밀 반응시간 측정에는 `PsychRTBox('GetSecs')`를 사용하고, `'ButtonDown'`은 박스가 정지(`'Stop'`)된 비반응 구간에서 단순 상태를 확인할 때 활용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychRTBox](https://psychtoolbox.org/docs/PsychRTBox) · 확인: 2026-12-25 · 관련: [PsychRTBox](PsychRTBox.md), [PsychRTBox('WaitButtonDown')](PsychRTBox-WaitButtonDown.md), [PsychRTBox('GetSecs')](PsychRTBox-GetSecs.md)</sub>
