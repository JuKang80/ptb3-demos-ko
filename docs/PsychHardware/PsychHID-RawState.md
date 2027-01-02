# PsychHID('RawState') — HID 요소의 보정 전 원시 상태 조회

> 📘 원문 번역본: [PsychHID('RawState') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-RawState.md)

지정한 USB HID 장치 요소가 현재 보고하는 보정 전 원시 상태값을 그대로 반환합니다.

## 자주 쓰는 예시

```matlab
rawVal = PsychHID('RawState', deviceIndex, elementIndex);
calVal = PsychHID('CalibratedState', deviceIndex, elementIndex);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 대상 USB HID 장치 번호 | 필수 |
| `elementNumber` | 상태를 읽을 HID 요소(element) 번호 | 필수 |
| `elementState` *(반환)* | 해당 요소가 보고한 보정 전 원시 상태값 | — |

## 주의할 점

- 조이스틱이나 회전 노브처럼 실제 출력 범위가 명목 범위보다 좁은 요소에서 관측된 최소·최대(`calMin`·`calMax`) 기준으로 스케일링된 값이 필요하면 `PsychHID('CalibratedState')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID](https://psychtoolbox.org/docs/PsychHID), [PsychHID-CalibratedState](https://psychtoolbox.org/docs/PsychHID-CalibratedState) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('CalibratedState')](PsychHID-CalibratedState.md), [PsychHID('Elements')](PsychHID-Elements.md)</sub>
