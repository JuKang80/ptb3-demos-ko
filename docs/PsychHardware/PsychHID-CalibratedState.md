# PsychHID('CalibratedState') — 보정된 HID 요소 상태 조회

> 📘 원문 번역본: [PsychHID('CalibratedState') — 원문 충실 번역](../../docs-full-ko/PsychHardware/PsychHID-CalibratedState.md)

지정한 USB HID 장치 요소의 원시 상태(`RawState`)를 관측된 최소·최대 범위(`calMin`, `calMax`)로 스케일링한 보정 값을 반환합니다.

## 자주 쓰는 예시

```matlab
state = PsychHID('CalibratedState', deviceIndex, elementIndex);
```

## 인자 한눈에 보기

| 인자 | 뜻 | 생략 시 |
|---|---|---|
| `deviceNumber` | 대상 USB HID 장치 번호 | 필수 |
| `elementNumber` | 상태를 읽을 HID 요소(element) 번호 | 필수 |
| `elementState` *(반환)* | `calMin`~`calMax` 범위로 보정된 현재 요소 상태값 | — |

## 주의할 점

- 조이스틱·회전 노브 등은 실제 출력 범위가 명목 범위보다 좁을 수 있으므로, 호출 전에 장치 요소를 양극단까지 움직여 `calMin`·`calMax`를 채워 두어야 합니다.
- 보정 전 원시 값이 필요할 때는 `PsychHID('RawState')`를 사용합니다.

---
<sub>출처: [psychtoolbox.org/docs/PsychHID-CalibratedState](https://psychtoolbox.org/docs/PsychHID-CalibratedState) · 확인: 2026-12-23 · 관련: [PsychHID](PsychHID.md), [PsychHID('RawState')](PsychHID-RawState.md), [PsychHID('Elements')](PsychHID-Elements.md)</sub>
